import PlLaw.Ext

/-! DU/2019/29: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_29
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2017/180" => .uchylony
  | "DU/2017/1971" => .obowiazujacy
  | "DU/2018/1270" => .uchylony
  | "DU/2018/1374" => .uchylony
  | "DU/2018/1508" => .uchylony
  | "DU/2018/1509" => .uchylony
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2018/1693" => .obowiazujacy
  | "DU/2018/1969" => .uchylony
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2341" => .obowiazujacy
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2018/2529" => .obowiazujacy
  | "DU/2018/756" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2003/844"⟩, ⟨5, "DU/2017/1971"⟩, ⟨7, "DU/2018/2245"⟩, ⟨7, "DU/1998/1118"⟩, ⟨12, "DU/2018/2341"⟩, ⟨12, "DU/2007/1379"⟩, ⟨15, "DU/1998/1118"⟩, ⟨69, "DU/2018/756"⟩, ⟨69, "DU/2018/1540"⟩, ⟨69, "DU/2018/2529"⟩, ⟨69, "DU/2001/734"⟩, ⟨70, "DU/2018/1693"⟩, ⟨70, "DU/2018/2192"⟩, ⟨70, "DU/2018/2245"⟩, ⟨70, "DU/2018/2354"⟩, ⟨70, "DU/2018/2529"⟩, ⟨70, "DU/2004/593"⟩, ⟨71, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2018/1969"⟩, ⟨7, "DU/2018/1270"⟩, ⟨12, "DU/2018/1374"⟩, ⟨69, "DU/2017/180"⟩, ⟨70, "DU/2018/1508"⟩, ⟨71, "DU/2018/1509"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_29
