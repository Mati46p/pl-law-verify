import PlLaw.Ext

/-! DU/2004/1843: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1843
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1993/284" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2004/1843" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2018/75" => .uchylony
  | "DU/2019/1349" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1360" => .uchylony
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2642" => .obowiazujacy
  | "DU/2023/1030" => .obowiazujacy
  | "DU/2023/127" => .uchylony
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/1360" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/217" => .uchylony
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/614" => .obowiazujacy
  | "DU/2023/818" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2004/1843"⟩, ⟨1, "DU/2019/1349"⟩, ⟨2, "DU/2023/614"⟩, ⟨3, "DU/2023/614"⟩, ⟨7, "DU/1993/284"⟩, ⟨11, "DU/2022/2600"⟩, ⟨11, "DU/2023/818"⟩, ⟨11, "DU/1997/557"⟩, ⟨66, "DU/2022/2642"⟩, ⟨66, "DU/2023/289"⟩, ⟨66, "DU/2023/614"⟩, ⟨66, "DU/2023/1030"⟩, ⟨66, "DU/2023/1429"⟩, ⟨66, "DU/2001/1070"⟩, ⟨68, "DU/2023/1429"⟩, ⟨68, "DU/2016/177"⟩, ⟨77, "DU/2022/2337"⟩, ⟨77, "DU/2022/2339"⟩, ⟨77, "DU/2023/326"⟩, ⟨77, "DU/2023/1285"⟩, ⟨77, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/75"⟩, ⟨11, "DU/2023/127"⟩, ⟨66, "DU/2023/217"⟩, ⟨68, "DU/2023/1360"⟩, ⟨77, "DU/2022/1360"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1843
