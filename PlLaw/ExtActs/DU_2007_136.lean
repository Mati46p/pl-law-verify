import PlLaw.Ext

/-! DU/2007/136: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_136
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/792" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2007/136" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2019/1348" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2020/1526" => .uchylony
  | "DU/2020/16" => .uchylony
  | "DU/2020/2268" => .uchylony
  | "DU/2020/2275" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/470" => .uchylony
  | "DU/2020/711" => .uchylony
  | "DU/2021/1005" => .obowiazujacy
  | "DU/2021/1129" => .uchylony
  | "DU/2021/442" => .uchylony
  | "DU/2021/541" => .uchylony
  | "DU/2021/802" => .obowiazujacy
  | "DU/2021/868" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2019/2020"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2007/136"⟩, ⟨1, "DU/2019/2020"⟩, ⟨3, "DU/1985/60"⟩, ⟨18, "DU/2020/2320"⟩, ⟨18, "DU/2000/1037"⟩, ⟨19, "DU/2000/1037"⟩, ⟨23, "DU/1985/60"⟩, ⟨24, "DU/1985/60"⟩, ⟨25, "DU/1985/60"⟩, ⟨30, "DU/2021/802"⟩, ⟨30, "DU/2021/1005"⟩, ⟨30, "DU/1994/627"⟩, ⟨38, "DU/1994/627"⟩, ⟨39, "DU/1995/792"⟩, ⟨41, "DU/2019/2019"⟩, ⟨42, "DU/2020/2275"⟩, ⟨42, "DU/2021/868"⟩, ⟨42, "DU/2016/1920"⟩, ⟨42, "DU/2009/100"⟩, ⟨43, "DU/1985/60"⟩, ⟨79, "DU/1994/627"⟩, ⟨85, "DU/1997/484"⟩, ⟨93, "DU/2019/2019"⟩, ⟨105, "DU/1994/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1348"⟩, ⟨3, "DU/2020/470"⟩, ⟨18, "DU/2020/1526"⟩, ⟨30, "DU/2020/2268"⟩, ⟨39, "DU/2020/16"⟩, ⟨41, "DU/2021/1129"⟩, ⟨42, "DU/2021/541"⟩, ⟨42, "DU/2020/711"⟩, ⟨85, "DU/2021/442"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_136
