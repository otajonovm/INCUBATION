<script setup>
import { onMounted, ref } from 'vue'
import { supabase } from '../../supabase'
import {
  cloneOfficialDepartment,
  isLegacyAreas,
  isLegacyDepartmentInfo,
  isLegacyServices,
  isLegacyStaff,
} from '../../data/departmentFallback'
import {
  fetchActivityAreasRaw,
  fetchDepartmentInfoRaw,
  fetchServicesRaw,
  fetchStaffRaw,
} from '../../services/departmentApi'

const official = cloneOfficialDepartment()
const info = ref(official.departmentInfo)
const staffRows = ref(official.staff)
const areas = ref(official.activityAreas)
const serviceRows = ref(official.services)
const usingDemo = ref(false)
const saving = ref(false)
const message = ref('')

const langs = ['uz', 'ru', 'en']

const ensureLoc = (value) => ({
  uz: value?.uz ?? '',
  ru: value?.ru ?? '',
  en: value?.en ?? '',
})

const normalizeInfo = (row) => {
  const base = cloneOfficialDepartment().departmentInfo
  if (!row) return base
  return {
    ...base,
    ...row,
    name: ensureLoc(row.name ?? base.name),
    about: ensureLoc(row.about ?? base.about),
    mission: ensureLoc(row.mission ?? base.mission),
    vision: ensureLoc(row.vision ?? base.vision),
    leadership: (Array.isArray(row.leadership) && row.leadership.length ? row.leadership : base.leadership).map((leader) => ({
      ...leader,
      position: ensureLoc(leader.position),
      reception_hours: ensureLoc(leader.reception_hours),
    })),
    contacts: {
      ...base.contacts,
      ...(row.contacts ?? {}),
      address: ensureLoc(row.contacts?.address ?? base.contacts.address),
      working_hours: ensureLoc(row.contacts?.working_hours ?? base.contacts.working_hours),
      patents: (Array.isArray(row.contacts?.patents) ? row.contacts.patents : base.contacts.patents).map((patent) => ({
        ...patent,
        kind: ensureLoc(patent.kind),
        title: ensureLoc(patent.title),
      })),
      resources: (Array.isArray(row.contacts?.resources) ? row.contacts.resources : base.contacts.resources).map((resource) => ({
        ...resource,
        label: ensureLoc(resource.label),
      })),
      notes: {
        incubation: ensureLoc(row.contacts?.notes?.incubation ?? base.contacts.notes.incubation),
        council: ensureLoc(row.contacts?.notes?.council ?? base.contacts.notes.council),
        monitoring: ensureLoc(row.contacts?.notes?.monitoring ?? base.contacts.notes.monitoring),
      },
      gallery: Array.isArray(row.contacts?.gallery) ? row.contacts.gallery : base.contacts.gallery,
    },
  }
}

const loadOfficialTemplate = () => {
  const next = cloneOfficialDepartment()
  info.value = next.departmentInfo
  staffRows.value = next.staff
  areas.value = next.activityAreas
  serviceRows.value = next.services
  message.value = 'Rasmiy maʼlumotlar formaga yuklandi. Saqlash tugmasini bosing.'
}

onMounted(async () => {
  try {
    const [remoteInfo, remoteStaff, remoteAreas, remoteServices] = await Promise.all([
      fetchDepartmentInfoRaw(),
      fetchStaffRaw(),
      fetchActivityAreasRaw(),
      fetchServicesRaw(),
    ])
    const demo = isLegacyDepartmentInfo(remoteInfo) || isLegacyStaff(remoteStaff) || isLegacyAreas(remoteAreas) || isLegacyServices(remoteServices)
    usingDemo.value = demo
    if (demo || !remoteInfo) {
      loadOfficialTemplate()
      message.value = 'Bazada namuna yozuvlar turibdi. Rasmiy maʼlumotlar formaga yuklandi — saqlasangiz sayt bazadagi yozuvlarni yangilaydi.'
      return
    }
    info.value = normalizeInfo(remoteInfo)
    staffRows.value = (remoteStaff?.length ? remoteStaff : cloneOfficialDepartment().staff).map((row) => ({
      ...row,
      unit: ensureLoc(row.unit),
      position: ensureLoc(row.position),
    }))
    areas.value = (remoteAreas?.length ? remoteAreas : cloneOfficialDepartment().activityAreas).map((row) => ({
      ...row,
      title: ensureLoc(row.title),
      description: ensureLoc(row.description),
    }))
    serviceRows.value = (remoteServices?.length ? remoteServices : cloneOfficialDepartment().services).map((row) => ({
      ...row,
      title: ensureLoc(row.title),
      description: ensureLoc(row.description),
    }))
  } catch (error) {
    console.error(error)
    loadOfficialTemplate()
    message.value = 'Bazadan oʻqib boʻlmadi. Rasmiy maʼlumotlar forma uchun yuklandi.'
  }
})

const addLeader = () => {
  info.value.leadership.push({
    full_name: '',
    position: { uz: '', ru: '', en: '' },
    photo_url: '',
    phone: '',
    email: '',
    reception_hours: { uz: '', ru: '', en: '' },
  })
}

const addStaff = () => {
  staffRows.value.push({
    unit: { uz: '', ru: '', en: '' },
    position: { uz: '', ru: '', en: '' },
    full_name: '',
    photo_url: '',
    phone: '',
    email: '',
    sort_order: (staffRows.value.length + 1) * 10,
  })
}

const addArea = () => {
  areas.value.push({
    slug: `area-${areas.value.length + 1}`,
    icon: 'sparkles',
    title: { uz: '', ru: '', en: '' },
    description: { uz: '', ru: '', en: '' },
    sort_order: (areas.value.length + 1) * 10,
  })
}

const addService = () => {
  serviceRows.value.push({
    slug: `service-${serviceRows.value.length + 1}`,
    icon: 'sparkles',
    title: { uz: '', ru: '', en: '' },
    description: { uz: '', ru: '', en: '' },
    sort_order: (serviceRows.value.length + 1) * 10,
  })
}

const addPatent = () => {
  info.value.contacts.patents.push({
    number: '',
    kind: { uz: '', ru: '', en: '' },
    title: { uz: '', ru: '', en: '' },
    authors: '',
    registered_on: '',
    image_url: '',
  })
}

const addResource = () => {
  info.value.contacts.resources.push({ label: { uz: '', ru: '', en: '' }, url: '' })
}

const replaceCatalog = async (table, rows) => {
  const slugs = rows.map((row) => row.slug).filter(Boolean)
  const deletion = slugs.length
    ? supabase.from(table).delete().not('slug', 'in', `(${slugs.join(',')})`)
    : supabase.from(table).delete().not('id', 'is', null)
  const { error: deleteError } = await deletion
  if (deleteError) throw deleteError
  if (!rows.length) return
  const payload = rows.map((row, index) => ({
    slug: row.slug,
    icon: row.icon || 'sparkles',
    title: ensureLoc(row.title),
    description: ensureLoc(row.description),
    sort_order: Number(row.sort_order) || (index + 1) * 10,
  }))
  const { error } = await supabase.from(table).upsert(payload, { onConflict: 'slug' })
  if (error) throw error
}

const saveDepartment = async () => {
  saving.value = true
  message.value = ''
  try {
    const payload = {
      id: 1,
      name: ensureLoc(info.value.name),
      about: ensureLoc(info.value.about),
      mission: ensureLoc(info.value.mission),
      vision: ensureLoc(info.value.vision),
      leadership: info.value.leadership.map((leader) => ({
        ...leader,
        position: ensureLoc(leader.position),
        reception_hours: ensureLoc(leader.reception_hours),
      })),
      contacts: info.value.contacts,
      updated_at: new Date().toISOString(),
    }
    const { error: infoError } = await supabase.from('department_info').upsert(payload)
    if (infoError) throw infoError

    const { error: staffDeleteError } = await supabase.from('staff').delete().not('id', 'is', null)
    if (staffDeleteError) throw staffDeleteError
    if (staffRows.value.length) {
      const { error: staffInsertError } = await supabase.from('staff').insert(
        staffRows.value.map((row, index) => ({
          unit: ensureLoc(row.unit),
          position: ensureLoc(row.position),
          full_name: row.full_name,
          photo_url: row.photo_url || null,
          phone: row.phone || null,
          email: row.email || null,
          sort_order: Number(row.sort_order) || (index + 1) * 10,
        })),
      )
      if (staffInsertError) throw staffInsertError
    }

    await replaceCatalog('activity_areas', areas.value)
    await replaceCatalog('services', serviceRows.value)
    usingDemo.value = false
    message.value = 'Boʻlim maʼlumotlari saqlandi.'
  } catch (error) {
    console.error(error)
    message.value = `Saqlashda xatolik: ${error.message ?? error}`
  } finally {
    saving.value = false
  }
}
</script>

<template>
  <div class="bg-white rounded-2xl p-6 md:p-8 shadow-[0_20px_40px_rgba(0,0,0,0.04)] mt-8">
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-6 border-b pb-4">
      <div>
        <h2 class="text-xl font-bold m-0">Boʻlim maʼlumotlari</h2>
        <p class="m-0 mt-1 text-sm text-[#53627f]">Nom, rahbar, aloqa, yoʻnalishlar, xizmatlar, patentlar va havolalar.</p>
      </div>
      <button type="button" class="px-4 py-2 bg-[#f8f9fc] border border-[#5e73ff]/20 text-[#2c4deb] rounded-lg text-sm font-bold" @click="loadOfficialTemplate">
        Rasmiy maʼlumotlarni yuklash
      </button>
    </div>

    <p v-if="usingDemo" class="mb-4 rounded-xl bg-amber-50 text-amber-800 px-4 py-3 text-sm">Bazada eski namuna yozuvlar bor. Saqlash ularni rasmiy maʼlumotlar bilan almashtiradi.</p>
    <p v-if="message" class="mb-4 rounded-xl bg-[#f8f9fc] text-[#1a2744] px-4 py-3 text-sm">{{ message }}</p>

    <div class="space-y-4">
      <div v-for="field in ['name', 'about', 'mission', 'vision']" :key="field">
        <label class="block text-sm font-semibold text-[#53627f] mb-2">{{ { name: 'Boʻlim nomi', about: 'Boʻlim haqida', mission: 'Missiya', vision: 'Maqsad' }[field] }}</label>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <textarea v-for="lang in langs" :key="lang" v-model="info[field][lang]" :rows="field === 'name' ? 2 : 4" class="w-full px-3 py-2 rounded-lg border border-gray-200 text-sm" :placeholder="lang"></textarea>
        </div>
      </div>
    </div>

    <div class="mt-8 grid grid-cols-1 md:grid-cols-2 gap-4">
      <label class="text-sm font-semibold text-[#53627f]">Telefon<input v-model="info.contacts.phone" class="mt-1 w-full px-3 py-2 rounded-lg border border-gray-200 font-normal" /></label>
      <label class="text-sm font-semibold text-[#53627f]">Qoʻshimcha telefon<input v-model="info.contacts.phone_secondary" class="mt-1 w-full px-3 py-2 rounded-lg border border-gray-200 font-normal" /></label>
      <label class="text-sm font-semibold text-[#53627f]">Elektron pochta<input v-model="info.contacts.email" class="mt-1 w-full px-3 py-2 rounded-lg border border-gray-200 font-normal" /></label>
      <label class="text-sm font-semibold text-[#53627f]">Qoʻshimcha pochta<input v-model="info.contacts.email_secondary" class="mt-1 w-full px-3 py-2 rounded-lg border border-gray-200 font-normal" /></label>
      <label class="text-sm font-semibold text-[#53627f] md:col-span-2">Veb-sayt<input v-model="info.contacts.website" class="mt-1 w-full px-3 py-2 rounded-lg border border-gray-200 font-normal" /></label>
      <div class="md:col-span-2">
        <p class="text-sm font-semibold text-[#53627f] mb-2">Manzil</p>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <input v-for="lang in langs" :key="lang" v-model="info.contacts.address[lang]" class="w-full px-3 py-2 rounded-lg border border-gray-200 text-sm" :placeholder="lang" />
        </div>
      </div>
      <div class="md:col-span-2">
        <p class="text-sm font-semibold text-[#53627f] mb-2">Ish vaqti</p>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <input v-for="lang in langs" :key="lang" v-model="info.contacts.working_hours[lang]" class="w-full px-3 py-2 rounded-lg border border-gray-200 text-sm" :placeholder="lang" />
        </div>
      </div>
    </div>

    <div class="mt-10">
      <div class="flex justify-between items-center mb-4">
        <h3 class="text-lg font-bold m-0">Rahbariyat</h3>
        <button type="button" class="px-3 py-2 bg-green-500 text-white rounded-lg text-sm font-semibold" @click="addLeader">Qoʻshish</button>
      </div>
      <div v-for="(leader, index) in info.leadership" :key="index" class="p-4 mb-4 rounded-xl border border-gray-100 bg-gray-50 space-y-3">
        <div class="flex justify-between gap-3">
          <input v-model="leader.full_name" placeholder="F.I.Sh." class="flex-1 px-3 py-2 rounded-lg border border-gray-200 text-sm font-semibold" />
          <button type="button" class="text-red-600 text-sm" @click="info.leadership.splice(index, 1)">Oʻchirish</button>
        </div>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <input v-for="lang in langs" :key="lang" v-model="leader.position[lang]" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" :placeholder="`Lavozim (${lang})`" />
        </div>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <input v-model="leader.phone" placeholder="Telefon" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" />
          <input v-model="leader.email" placeholder="Email" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" />
          <input v-model="leader.photo_url" placeholder="Rasm URL" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" />
        </div>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <input v-for="lang in langs" :key="lang" v-model="leader.reception_hours[lang]" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" :placeholder="`Qabul (${lang})`" />
        </div>
      </div>
    </div>

    <div class="mt-8">
      <div class="flex justify-between items-center mb-4">
        <h3 class="text-lg font-bold m-0">Xodimlar</h3>
        <button type="button" class="px-3 py-2 bg-green-500 text-white rounded-lg text-sm font-semibold" @click="addStaff">Qoʻshish</button>
      </div>
      <div v-for="(member, index) in staffRows" :key="member.id ?? index" class="p-4 mb-4 rounded-xl border border-gray-100 bg-gray-50 space-y-3">
        <div class="flex justify-between gap-3">
          <input v-model="member.full_name" placeholder="F.I.Sh." class="flex-1 px-3 py-2 rounded-lg border border-gray-200 text-sm font-semibold" />
          <button type="button" class="text-red-600 text-sm" @click="staffRows.splice(index, 1)">Oʻchirish</button>
        </div>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <input v-for="lang in langs" :key="`unit-${lang}`" v-model="member.unit[lang]" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" :placeholder="`Boʻlinma (${lang})`" />
        </div>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <input v-for="lang in langs" :key="`pos-${lang}`" v-model="member.position[lang]" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" :placeholder="`Lavozim (${lang})`" />
        </div>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <input v-model="member.phone" placeholder="Telefon" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" />
          <input v-model="member.email" placeholder="Email" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" />
          <input v-model="member.photo_url" placeholder="Rasm URL" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" />
        </div>
      </div>
    </div>

    <div class="mt-8">
      <div class="flex justify-between items-center mb-4">
        <h3 class="text-lg font-bold m-0">Faoliyat yoʻnalishlari</h3>
        <button type="button" class="px-3 py-2 bg-green-500 text-white rounded-lg text-sm font-semibold" @click="addArea">Qoʻshish</button>
      </div>
      <div v-for="(area, index) in areas" :key="area.slug + index" class="p-4 mb-4 rounded-xl border border-gray-100 bg-gray-50 space-y-3">
        <div class="grid grid-cols-1 md:grid-cols-[1fr_140px_auto] gap-3">
          <input v-model="area.slug" placeholder="slug" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" />
          <input v-model="area.icon" placeholder="icon" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" />
          <button type="button" class="text-red-600 text-sm" @click="areas.splice(index, 1)">Oʻchirish</button>
        </div>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <input v-for="lang in langs" :key="lang" v-model="area.title[lang]" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" :placeholder="`Sarlavha (${lang})`" />
        </div>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <textarea v-for="lang in langs" :key="lang" v-model="area.description[lang]" rows="3" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" :placeholder="`Tavsif (${lang})`"></textarea>
        </div>
      </div>
    </div>

    <div class="mt-8">
      <div class="flex justify-between items-center mb-4">
        <h3 class="text-lg font-bold m-0">Xizmatlar</h3>
        <button type="button" class="px-3 py-2 bg-green-500 text-white rounded-lg text-sm font-semibold" @click="addService">Qoʻshish</button>
      </div>
      <div v-for="(service, index) in serviceRows" :key="service.slug + index" class="p-4 mb-4 rounded-xl border border-gray-100 bg-gray-50 space-y-3">
        <div class="grid grid-cols-1 md:grid-cols-[1fr_140px_auto] gap-3">
          <input v-model="service.slug" placeholder="slug" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" />
          <input v-model="service.icon" placeholder="icon" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" />
          <button type="button" class="text-red-600 text-sm" @click="serviceRows.splice(index, 1)">Oʻchirish</button>
        </div>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <input v-for="lang in langs" :key="lang" v-model="service.title[lang]" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" :placeholder="`Sarlavha (${lang})`" />
        </div>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <textarea v-for="lang in langs" :key="lang" v-model="service.description[lang]" rows="3" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" :placeholder="`Tavsif (${lang})`"></textarea>
        </div>
      </div>
    </div>

    <div class="mt-8">
      <div class="flex justify-between items-center mb-4">
        <h3 class="text-lg font-bold m-0">Patentlar</h3>
        <button type="button" class="px-3 py-2 bg-green-500 text-white rounded-lg text-sm font-semibold" @click="addPatent">Qoʻshish</button>
      </div>
      <div v-for="(patent, index) in info.contacts.patents" :key="index" class="p-4 mb-4 rounded-xl border border-gray-100 bg-gray-50 space-y-3">
        <div class="grid grid-cols-1 md:grid-cols-[1fr_1fr_auto] gap-3">
          <input v-model="patent.number" placeholder="Raqam" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" />
          <input v-model="patent.registered_on" placeholder="Sana" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" />
          <button type="button" class="text-red-600 text-sm" @click="info.contacts.patents.splice(index, 1)">Oʻchirish</button>
        </div>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <input v-for="lang in langs" :key="lang" v-model="patent.kind[lang]" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" :placeholder="`Turi (${lang})`" />
        </div>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <textarea v-for="lang in langs" :key="lang" v-model="patent.title[lang]" rows="2" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" :placeholder="`Nomi (${lang})`"></textarea>
        </div>
        <input v-model="patent.authors" placeholder="Mualliflar" class="w-full px-3 py-2 rounded-lg border border-gray-200 text-sm" />
        <input v-model="patent.image_url" placeholder="Patent rasmi URL" class="w-full px-3 py-2 rounded-lg border border-gray-200 text-sm" />
      </div>
    </div>

    <div class="mt-8 space-y-4">
      <div v-for="noteKey in ['incubation', 'council', 'monitoring']" :key="noteKey">
        <p class="text-sm font-semibold text-[#53627f] mb-2">{{ { incubation: 'Inkubatsiya markazi', council: 'Ilmiy-texnik kengash', monitoring: 'Monitoring' }[noteKey] }}</p>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <textarea v-for="lang in langs" :key="lang" v-model="info.contacts.notes[noteKey][lang]" rows="3" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" :placeholder="lang"></textarea>
        </div>
      </div>
    </div>

    <div class="mt-8">
      <div class="flex justify-between items-center mb-4">
        <h3 class="text-lg font-bold m-0">Havolalar</h3>
        <button type="button" class="px-3 py-2 bg-green-500 text-white rounded-lg text-sm font-semibold" @click="addResource">Qoʻshish</button>
      </div>
      <div v-for="(resource, index) in info.contacts.resources" :key="index" class="grid grid-cols-1 md:grid-cols-[1fr_1fr_1fr_1.4fr_auto] gap-2 mb-3">
        <input v-for="lang in langs" :key="lang" v-model="resource.label[lang]" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" :placeholder="lang" />
        <input v-model="resource.url" placeholder="https://" class="px-3 py-2 rounded-lg border border-gray-200 text-sm" />
        <button type="button" class="text-red-600 text-sm" @click="info.contacts.resources.splice(index, 1)">Oʻchirish</button>
      </div>
    </div>

    <div class="mt-8">
      <div class="flex justify-between items-center mb-4">
        <h3 class="text-lg font-bold m-0">Inkubatsiya rasmlari</h3>
        <button type="button" class="px-3 py-2 bg-green-500 text-white rounded-lg text-sm font-semibold" @click="info.contacts.gallery.push('')">Qoʻshish</button>
      </div>
      <div v-for="(image, index) in info.contacts.gallery" :key="index" class="flex gap-2 mb-2">
        <input v-model="info.contacts.gallery[index]" class="flex-1 px-3 py-2 rounded-lg border border-gray-200 text-sm" placeholder="https://" />
        <button type="button" class="text-red-600 text-sm" @click="info.contacts.gallery.splice(index, 1)">Oʻchirish</button>
      </div>
    </div>

    <div class="mt-8 pt-6 border-t flex justify-end">
      <button type="button" :disabled="saving" class="bg-linear-to-r from-[#2c4deb] to-[#5e73ff] text-white px-8 py-3.5 rounded-xl font-bold disabled:opacity-60" @click="saveDepartment">
        {{ saving ? 'Saqlanmoqda...' : 'Boʻlim maʼlumotlarini saqlash' }}
      </button>
    </div>
  </div>
</template>
