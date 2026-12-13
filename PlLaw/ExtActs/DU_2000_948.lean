import PlLaw.Ext

/-! DU/2000/948: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_948
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1975/105" => .uchylony
  | "DU/1981/122" => .obowiazujacy
  | "DU/1983/144" => .uchylony
  | "DU/1984/272" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1990/59" => .uchylony
  | "DU/1991/329" => .obowiazujacy
  | "DU/1991/372" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1991/422" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/457" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/491" => .uchylony
  | "DU/1991/512" => .uchylony
  | "DU/1991/80" => .uchylony
  | "DU/1992/315" => .uchylony
  | "DU/1992/84" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/2" => .uchylony
  | "DU/1995/420" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/474" => .uchylony
  | "DU/1995/682" => .uchylony
  | "DU/1995/791" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/1996/43" => .uchylony
  | "DU/1996/461" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/687" => .uchylony
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/1041" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/128" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/511" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/569" => .obowiazujacy
  | "DU/1997/591" => .uchylony
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/675" => .uchylony
  | "DU/1997/692" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/933" => .uchylony
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/1015" => .uchylony
  | "DU/1998/1112" => .uchylony
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/431" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/684" => .uchylony
  | "DU/1998/715" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1062" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1215" => .obowiazujacy
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/255" => .uchylony
  | "DU/1999/256" => .uchylony
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/934" => .uchylony
  | "DU/1999/935" => .uchylony
  | "DU/1999/95" => .uchylony
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/238" => .obowiazujacy
  | "DU/2000/26" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/28" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/383" => .obowiazujacy
  | "DU/2000/384" => .uchylony
  | "DU/2000/489" => .uchylony
  | "DU/2000/543" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/601" => .uchylony
  | "DU/2000/678" => .obowiazujacy
  | "DU/2000/693" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/820" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1997/661"⟩, ⟨2, "DU/1997/770"⟩, ⟨2, "DU/1998/668"⟩, ⟨2, "DU/1998/756"⟩, ⟨2, "DU/1998/1118"⟩, ⟨14, "DU/1996/561"⟩, ⟨14, "DU/1996/775"⟩, ⟨14, "DU/1997/184"⟩, ⟨14, "DU/1997/603"⟩, ⟨14, "DU/1997/673"⟩, ⟨14, "DU/1997/770"⟩, ⟨14, "DU/1997/926"⟩, ⟨14, "DU/1998/668"⟩, ⟨14, "DU/1999/400"⟩, ⟨14, "DU/2000/180"⟩, ⟨14, "DU/2000/306"⟩, ⟨14, "DU/2000/383"⟩, ⟨14, "DU/2000/703"⟩, ⟨45, "DU/1974/141"⟩, ⟨56, "DU/1984/272"⟩, ⟨57, "DU/1998/668"⟩, ⟨98, "DU/1998/669"⟩, ⟨98, "DU/1998/715"⟩, ⟨98, "DU/2000/702"⟩, ⟨107, "DU/1998/887"⟩, ⟨107, "DU/1998/1118"⟩, ⟨107, "DU/1999/228"⟩, ⟨107, "DU/1999/636"⟩, ⟨107, "DU/1999/875"⟩, ⟨107, "DU/1999/1256"⟩, ⟨107, "DU/2000/118"⟩, ⟨134, "DU/1997/926"⟩, ⟨134, "DU/1997/1083"⟩, ⟨134, "DU/1998/668"⟩, ⟨134, "DU/1999/1062"⟩, ⟨165, "DU/1964/93"⟩, ⟨167, "DU/1995/574"⟩, ⟨167, "DU/1997/554"⟩, ⟨167, "DU/1998/668"⟩, ⟨167, "DU/2000/702"⟩, ⟨196, "DU/1997/484"⟩, ⟨196, "DU/1997/511"⟩, ⟨196, "DU/2000/693"⟩, ⟨210, "DU/1997/741"⟩, ⟨232, "DU/1974/141"⟩, ⟨253, "DU/1997/741"⟩, ⟨270, "DU/1992/84"⟩, ⟨270, "DU/1996/110"⟩, ⟨270, "DU/2000/136"⟩, ⟨291, "DU/1974/141"⟩, ⟨302, "DU/1974/141"⟩, ⟨313, "DU/1960/168"⟩, ⟨316, "DU/1997/255"⟩, ⟨316, "DU/1997/403"⟩, ⟨316, "DU/1997/569"⟩, ⟨316, "DU/1997/692"⟩, ⟨316, "DU/1997/770"⟩, ⟨316, "DU/1997/776"⟩, ⟨316, "DU/1998/431"⟩, ⟨316, "DU/1998/668"⟩, ⟨316, "DU/1998/887"⟩, ⟨316, "DU/1998/1118"⟩, ⟨316, "DU/1999/636"⟩, ⟨316, "DU/2000/136"⟩, ⟨324, "DU/1999/801"⟩, ⟨339, "DU/1974/141"⟩, ⟨340, "DU/1974/141"⟩, ⟨354, "DU/1995/426"⟩, ⟨354, "DU/1996/189"⟩, ⟨354, "DU/1996/496"⟩, ⟨354, "DU/1996/703"⟩, ⟨354, "DU/1997/349"⟩, ⟨354, "DU/1997/770"⟩, ⟨354, "DU/1997/940"⟩, ⟨354, "DU/1998/756"⟩, ⟨354, "DU/2000/306"⟩, ⟨357, "DU/1991/329"⟩, ⟨357, "DU/1991/444"⟩, ⟨357, "DU/1991/464"⟩, ⟨357, "DU/1993/82"⟩, ⟨357, "DU/1993/280"⟩, ⟨357, "DU/1994/3"⟩, ⟨357, "DU/1994/547"⟩, ⟨357, "DU/1995/791"⟩, ⟨357, "DU/1996/496"⟩, ⟨357, "DU/1996/561"⟩, ⟨357, "DU/1996/775"⟩, ⟨357, "DU/1997/272"⟩, ⟨357, "DU/1997/769"⟩, ⟨357, "DU/1997/770"⟩, ⟨357, "DU/1997/777"⟩, ⟨357, "DU/2000/306"⟩, ⟨357, "DU/1981/122"⟩, ⟨360, "DU/1994/591"⟩, ⟨360, "DU/1996/110"⟩, ⟨360, "DU/1997/661"⟩, ⟨360, "DU/1997/769"⟩, ⟨360, "DU/1997/1041"⟩, ⟨360, "DU/1998/668"⟩, ⟨360, "DU/1998/756"⟩, ⟨360, "DU/1998/1115"⟩, ⟨360, "DU/2000/136"⟩, ⟨372, "DU/1996/561"⟩, ⟨372, "DU/1996/775"⟩, ⟨372, "DU/1997/184"⟩, ⟨372, "DU/1997/603"⟩, ⟨372, "DU/1997/673"⟩, ⟨372, "DU/1997/770"⟩, ⟨372, "DU/1997/926"⟩, ⟨372, "DU/1998/668"⟩, ⟨372, "DU/1999/400"⟩, ⟨372, "DU/2000/180"⟩, ⟨372, "DU/2000/306"⟩, ⟨372, "DU/2000/383"⟩, ⟨372, "DU/2000/703"⟩, ⟨373, "DU/1998/668"⟩, ⟨405, "DU/1997/593"⟩, ⟨405, "DU/1998/668"⟩, ⟨408, "DU/1997/769"⟩, ⟨408, "DU/2000/702"⟩, ⟨409, "DU/1998/668"⟩, ⟨409, "DU/1998/1115"⟩, ⟨409, "DU/2000/136"⟩, ⟨410, "DU/1998/1118"⟩, ⟨410, "DU/1999/360"⟩, ⟨410, "DU/1999/774"⟩, ⟨410, "DU/1999/801"⟩, ⟨410, "DU/1999/1215"⟩, ⟨410, "DU/2000/26"⟩, ⟨410, "DU/2000/118"⟩, ⟨410, "DU/2000/238"⟩, ⟨410, "DU/2000/678"⟩, ⟨415, "DU/1989/192"⟩, ⟨415, "DU/1990/206"⟩, ⟨415, "DU/1996/110"⟩, ⟨415, "DU/1996/461"⟩, ⟨415, "DU/1998/668"⟩, ⟨415, "DU/1998/1118"⟩, ⟨415, "DU/1999/360"⟩, ⟨415, "DU/1999/774"⟩, ⟨415, "DU/1999/801"⟩, ⟨415, "DU/1999/1215"⟩, ⟨415, "DU/2000/26"⟩, ⟨415, "DU/2000/118"⟩, ⟨415, "DU/2000/238"⟩, ⟨415, "DU/2000/678"⟩, ⟨474, "DU/1997/661"⟩, ⟨474, "DU/1997/770"⟩, ⟨474, "DU/1998/668"⟩, ⟨474, "DU/1998/756"⟩, ⟨474, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/1995/474"⟩, ⟨2, "DU/1996/687"⟩, ⟨2, "DU/1997/153"⟩, ⟨2, "DU/1997/591"⟩, ⟨14, "DU/1997/945"⟩, ⟨14, "DU/1999/1178"⟩, ⟨56, "DU/2000/601"⟩, ⟨57, "DU/1997/591"⟩, ⟨57, "DU/1999/934"⟩, ⟨61, "DU/1997/591"⟩, ⟨98, "DU/1997/754"⟩, ⟨98, "DU/1997/945"⟩, ⟨98, "DU/2000/270"⟩, ⟨107, "DU/1999/802"⟩, ⟨123, "DU/1997/754"⟩, ⟨134, "DU/1999/95"⟩, ⟨167, "DU/1995/420"⟩, ⟨167, "DU/1997/754"⟩, ⟨196, "DU/2000/550"⟩, ⟨210, "DU/2000/543"⟩, ⟨270, "DU/1990/19"⟩, ⟨270, "DU/1990/59"⟩, ⟨270, "DU/1990/298"⟩, ⟨270, "DU/1991/372"⟩, ⟨270, "DU/1991/457"⟩, ⟨270, "DU/1991/491"⟩, ⟨270, "DU/1994/1"⟩, ⟨316, "DU/1997/128"⟩, ⟨316, "DU/1997/153"⟩, ⟨316, "DU/1998/684"⟩, ⟨316, "DU/1998/1112"⟩, ⟨316, "DU/2000/384"⟩, ⟨316, "DU/2000/550"⟩, ⟨316, "DU/2000/820"⟩, ⟨316, "DU/1995/1"⟩, ⟨324, "DU/1997/933"⟩, ⟨354, "DU/1991/512"⟩, ⟨354, "DU/1994/1"⟩, ⟨354, "DU/1996/43"⟩, ⟨354, "DU/1997/153"⟩, ⟨354, "DU/1997/751"⟩, ⟨357, "DU/1991/80"⟩, ⟨357, "DU/1994/368"⟩, ⟨357, "DU/1995/2"⟩, ⟨357, "DU/1995/474"⟩, ⟨357, "DU/1996/405"⟩, ⟨357, "DU/1997/675"⟩, ⟨360, "DU/1991/408"⟩, ⟨360, "DU/1992/315"⟩, ⟨360, "DU/1995/682"⟩, ⟨360, "DU/1999/255"⟩, ⟨360, "DU/1999/256"⟩, ⟨360, "DU/1999/935"⟩, ⟨360, "DU/2000/28"⟩, ⟨360, "DU/2000/489"⟩, ⟨372, "DU/1997/945"⟩, ⟨372, "DU/1999/1178"⟩, ⟨373, "DU/1997/591"⟩, ⟨373, "DU/1999/934"⟩, ⟨408, "DU/1998/1015"⟩, ⟨408, "DU/1999/1178"⟩, ⟨415, "DU/1983/144"⟩, ⟨415, "DU/1991/422"⟩, ⟨415, "DU/1995/17"⟩, ⟨415, "DU/1975/105"⟩, ⟨432, "DU/1997/591"⟩, ⟨474, "DU/1995/474"⟩, ⟨474, "DU/1996/687"⟩, ⟨474, "DU/1997/153"⟩, ⟨474, "DU/1997/591"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_948
