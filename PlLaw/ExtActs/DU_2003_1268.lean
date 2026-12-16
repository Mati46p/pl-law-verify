import PlLaw.Ext

/-! DU/2003/1268: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1268
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/267" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2025/619" => .obowiazujacy
  | "DU/2026/26" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2013/1650"⟩, ⟨4, "DU/2006/1043"⟩, ⟨18, "DU/1998/1118"⟩, ⟨19, "DU/2019/1622"⟩, ⟨19, "DU/1998/1118"⟩, ⟨19, "DU/1998/887"⟩, ⟨27, "DU/2019/1818"⟩, ⟨49, "DU/2023/1429"⟩, ⟨52, "DU/1964/93"⟩, ⟨60, "DU/2023/658"⟩, ⟨79, "DU/2019/1818"⟩, ⟨88, "DU/1998/887"⟩, ⟨98, "DU/2011/1175"⟩, ⟨101, "DU/2011/1175"⟩, ⟨116, "DU/2018/2192"⟩, ⟨123, "DU/1960/168"⟩, ⟨130, "DU/2025/619"⟩, ⟨131, "DU/2026/26"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨107, "DU/1982/267"⟩, ⟨108, "DU/1982/267"⟩, ⟨110, "DU/1982/267"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1268
