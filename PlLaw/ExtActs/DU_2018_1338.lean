import PlLaw.Ext

/-! DU/2018/1338: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1338
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/131" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/1063" => .uchylony
  | "DU/2017/1226" => .uchylony
  | "DU/2017/1398" => .uchylony
  | "DU/2017/2056" => .obowiazujacy
  | "DU/2017/2117" => .uchylony
  | "DU/2017/2205" => .uchylony
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2017/283" => .uchylony
  | "DU/2017/32" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/376" => .uchylony
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/623" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/927" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/650"⟩, ⟨0, "DU/2016/542"⟩, ⟨85, "DU/2018/317"⟩, ⟨85, "DU/1991/131"⟩, ⟨86, "DU/2017/2056"⟩, ⟨86, "DU/2018/650"⟩, ⟨86, "DU/2001/25"⟩, ⟨87, "DU/2018/650"⟩, ⟨87, "DU/2001/636"⟩, ⟨90, "DU/2018/138"⟩, ⟨90, "DU/2018/398"⟩, ⟨90, "DU/2018/650"⟩, ⟨90, "DU/2002/1007"⟩, ⟨101, "DU/2018/650"⟩, ⟨101, "DU/2002/1360"⟩, ⟨118, "DU/2017/2361"⟩, ⟨118, "DU/2018/650"⟩, ⟨118, "DU/2018/927"⟩, ⟨118, "DU/2003/789"⟩, ⟨124, "DU/2007/589"⟩, ⟨125, "DU/2017/32"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1398"⟩, ⟨85, "DU/2017/2205"⟩, ⟨86, "DU/2017/1063"⟩, ⟨87, "DU/2018/376"⟩, ⟨90, "DU/2017/283"⟩, ⟨101, "DU/2017/1226"⟩, ⟨118, "DU/2017/2117"⟩, ⟨124, "DU/2018/623"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1338
