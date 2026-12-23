import PlLaw.Ext

/-! DU/2022/1259: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1259
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1269" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2020/1320" => .uchylony
  | "DU/2020/1754" => .uchylony
  | "DU/2020/2072" => .uchylony
  | "DU/2021/1080" => .obowiazujacy
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1236" => .obowiazujacy
  | "DU/2021/137" => .uchylony
  | "DU/2021/177" => .uchylony
  | "DU/2021/1904" => .uchylony
  | "DU/2022/1247" => .uchylony
  | "DU/2022/480" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/480"⟩, ⟨0, "DU/2018/5"⟩, ⟨66, "DU/2022/655"⟩, ⟨66, "DU/1997/753"⟩, ⟨82, "DU/2022/375"⟩, ⟨82, "DU/1998/1016"⟩, ⟨85, "DU/2021/1080"⟩, ⟨85, "DU/2021/1236"⟩, ⟨85, "DU/2022/655"⟩, ⟨85, "DU/2001/1070"⟩, ⟨109, "DU/2002/1269"⟩, ⟨113, "DU/2016/177"⟩, ⟨153, "DU/2021/1162"⟩, ⟨153, "DU/2022/655"⟩, ⟨153, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1904"⟩, ⟨66, "DU/2020/1754"⟩, ⟨82, "DU/2021/177"⟩, ⟨85, "DU/2020/2072"⟩, ⟨109, "DU/2021/137"⟩, ⟨113, "DU/2022/1247"⟩, ⟨153, "DU/2020/1320"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1259
