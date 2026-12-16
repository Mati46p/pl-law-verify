import PlLaw.Ext

/-! DU/1982/145: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_145
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2207" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/823" => .obowiazujacy
  | "DU/2021/945" => .uchylony
  | "DU/2022/1166" => .uchylony
  | "DU/2022/1184" => .uchylony
  | "DU/2022/1268" => .obowiazujacy
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1667" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2699" => .obowiazujacy
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/285" => .uchylony
  | "DU/2024/273" => .uchylony
  | "DU/2024/307" => .uchylony
  | "DU/2024/334" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1860"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1982/145"⟩, ⟨1, "DU/2023/1860"⟩, ⟨15, "DU/2023/2760"⟩, ⟨15, "DU/1997/926"⟩, ⟨43, "DU/2020/823"⟩, ⟨43, "DU/2002/1069"⟩, ⟨44, "DU/2002/1069"⟩, ⟨45, "DU/2002/1069"⟩, ⟨104, "DU/1974/141"⟩, ⟨115, "DU/2023/1860"⟩, ⟨115, "DU/2023/2699"⟩, ⟨115, "DU/2020/2320"⟩, ⟨118, "DU/2024/334"⟩, ⟨118, "DU/2001/1070"⟩, ⟨133, "DU/2006/1592"⟩, ⟨153, "DU/2022/1268"⟩, ⟨153, "DU/2023/1860"⟩, ⟨153, "DU/1982/124"⟩, ⟨157, "DU/1982/124"⟩, ⟨164, "DU/1982/124"⟩, ⟨187, "DU/1960/168"⟩, ⟨209, "DU/1960/168"⟩, ⟨248, "DU/1982/124"⟩, ⟨249, "DU/1982/124"⟩, ⟨266, "DU/1960/168"⟩, ⟨275, "DU/2023/1667"⟩, ⟨275, "DU/2002/1679"⟩, ⟨344, "DU/1960/168"⟩, ⟨375, "DU/2023/1720"⟩, ⟨375, "DU/2019/2019"⟩, ⟨418, "DU/1982/124"⟩, ⟨491, "DU/1960/168"⟩, ⟨532, "DU/2015/1255"⟩, ⟨584, "DU/2002/1069"⟩, ⟨634, "DU/2015/1255"⟩, ⟨649, "DU/2005/565"⟩, ⟨675, "DU/1974/141"⟩, ⟨772, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1166"⟩, ⟨15, "DU/2023/2383"⟩, ⟨115, "DU/2023/285"⟩, ⟨133, "DU/2024/273"⟩, ⟨153, "DU/2022/1184"⟩, ⟨275, "DU/2020/2207"⟩, ⟨375, "DU/2023/1605"⟩, ⟨532, "DU/2021/945"⟩, ⟨649, "DU/2024/307"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_145
