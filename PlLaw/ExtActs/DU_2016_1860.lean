import PlLaw.Ext

/-! DU/2016/1860: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1860
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2023/1923" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1283" => .uchylony
  | "DU/2024/146" => .uchylony
  | "DU/2024/1562" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1593" => .obowiazujacy
  | "DU/2024/1615" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | "DU/2024/177" => .uchylony
  | "DU/2024/323" => .uchylony
  | "DU/2024/737" => .uchylony
  | "DU/2024/742" => .obowiazujacy
  | "DU/2024/743" => .obowiazujacy
  | "DU/2024/799" => .uchylony
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/1572"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2016/1860"⟩, ⟨1, "DU/2024/1572"⟩, ⟨6, "DU/2024/858"⟩, ⟨6, "DU/2024/1222"⟩, ⟨6, "DU/2024/1593"⟩, ⟨6, "DU/2024/1615"⟩, ⟨6, "DU/2004/2135"⟩, ⟨7, "DU/2024/742"⟩, ⟨7, "DU/2024/743"⟩, ⟨7, "DU/2024/858"⟩, ⟨7, "DU/2024/1572"⟩, ⟨7, "DU/2004/2135"⟩, ⟨7, "DU/2011/887"⟩, ⟨21, "DU/2004/2135"⟩, ⟨35, "DU/2011/654"⟩, ⟨35, "DU/2004/2135"⟩, ⟨36, "DU/2004/2135"⟩, ⟨43, "DU/2011/887"⟩, ⟨49, "DU/2011/887"⟩, ⟨56, "DU/2024/1572"⟩, ⟨56, "DU/2024/1717"⟩, ⟨64, "DU/2024/858"⟩, ⟨64, "DU/2024/1615"⟩, ⟨64, "DU/2003/2255"⟩, ⟨66, "DU/2003/2255"⟩, ⟨69, "DU/2003/2255"⟩, ⟨71, "DU/2003/2255"⟩, ⟨73, "DU/2024/1572"⟩, ⟨73, "DU/2004/593"⟩, ⟨81, "DU/2024/854"⟩, ⟨81, "DU/2024/1562"⟩, ⟨81, "DU/2024/1635"⟩, ⟨81, "DU/2017/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1923"⟩, ⟨6, "DU/2024/146"⟩, ⟨7, "DU/2024/177"⟩, ⟨35, "DU/2024/799"⟩, ⟨64, "DU/2024/323"⟩, ⟨73, "DU/2024/1283"⟩, ⟨81, "DU/2024/737"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1860
