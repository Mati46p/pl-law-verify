import PlLaw.Ext

/-! DU/2016/2073: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2073
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2016/2073" => .obowiazujacy
  | "DU/2017/1523" => .uchylony
  | "DU/2017/1904" => .uchylony
  | "DU/2017/2142" => .uchylony
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/106" => .obowiazujacy
  | "DU/2018/1270" => .uchylony
  | "DU/2018/23" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/2073"⟩, ⟨0, "DU/2017/1947"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2017/1947"⟩, ⟨56, "DU/1998/1118"⟩, ⟨59, "DU/2017/2203"⟩, ⟨59, "DU/2018/106"⟩, ⟨59, "DU/2018/650"⟩, ⟨59, "DU/2018/1000"⟩, ⟨59, "DU/1982/214"⟩, ⟨70, "DU/2001/1070"⟩, ⟨113, "DU/2001/1070"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨56, "DU/2018/1270"⟩, ⟨59, "DU/2017/2142"⟩, ⟨70, "DU/2018/23"⟩, ⟨113, "DU/2017/1904"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2073
