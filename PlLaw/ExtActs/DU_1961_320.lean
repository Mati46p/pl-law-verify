import PlLaw.Ext

/-! DU/1961/320: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1961_320
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1925/243" => .uchylony
  | "DU/1930/126" => .uchylony
  | "DU/1930/600" => .uchylony
  | "DU/1933/117" => .uchylony
  | "DU/1934/976" => .uchylony
  | "DU/1949/295" => .uchylony
  | "DU/1961/320" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2012/1068" => .obowiazujacy
  | "DU/2016/1207" => .uchylony
  | "DU/2018/577" => .uchylony
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1374" => .obowiazujacy
  | "DU/2019/1452" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1469" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/2197" => .obowiazujacy
  | "DU/2019/2303" => .obowiazujacy
  | "DU/2019/52" => .uchylony
  | "DU/2019/55" => .obowiazujacy
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2019/730"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1961/320"⟩, ⟨1, "DU/2019/730"⟩, ⟨9, "DU/2019/1374"⟩, ⟨9, "DU/2012/1068"⟩, ⟨10, "DU/2019/1702"⟩, ⟨10, "DU/2019/2197"⟩, ⟨10, "DU/2019/2303"⟩, ⟨10, "DU/2011/1368"⟩, ⟨36, "DU/2019/55"⟩, ⟨36, "DU/2019/60"⟩, ⟨36, "DU/2019/125"⟩, ⟨36, "DU/2019/1469"⟩, ⟨36, "DU/2019/1495"⟩, ⟨36, "DU/2001/1070"⟩, ⟨42, "DU/1998/1125"⟩, ⟨47, "DU/1998/1125"⟩, ⟨102, "DU/2001/1070"⟩, ⟨154, "DU/2012/1068"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1207"⟩, ⟨10, "DU/2019/1452"⟩, ⟨36, "DU/2019/52"⟩, ⟨42, "DU/2018/577"⟩, ⟨273, "DU/1925/243"⟩, ⟨273, "DU/1930/126"⟩, ⟨273, "DU/1930/600"⟩, ⟨273, "DU/1933/117"⟩, ⟨273, "DU/1934/976"⟩, ⟨273, "DU/1949/295"⟩, ⟨275, "DU/1925/243"⟩, ⟨275, "DU/1930/126"⟩, ⟨275, "DU/1930/600"⟩, ⟨275, "DU/1933/117"⟩, ⟨275, "DU/1934/976"⟩, ⟨275, "DU/1949/295"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1961_320
