import PlLaw.Ext

/-! DU/2019/1078: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1078
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2017/1318" => .uchylony
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1510" => .uchylony
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2190" => .uchylony
  | "DU/2018/2219" => .obowiazujacy
  | "DU/2018/996" => .uchylony
  | "DU/2019/357" => .uchylony
  | "DU/2019/492" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/959" => .obowiazujacy
  | "DU/2019/993" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨24, "DU/2006/1410"⟩, ⟨25, "DU/2017/59"⟩, ⟨45, "DU/2004/2135"⟩, ⟨56, "DU/2009/417"⟩, ⟨59, "DU/2009/417"⟩, ⟨61, "DU/2009/417"⟩, ⟨63, "DU/2004/2135"⟩, ⟨66, "DU/2004/2135"⟩, ⟨69, "DU/2004/2135"⟩, ⟨79, "DU/2017/59"⟩, ⟨80, "DU/2018/2219"⟩, ⟨80, "DU/2019/492"⟩, ⟨80, "DU/2019/730"⟩, ⟨80, "DU/2019/959"⟩, ⟨80, "DU/2011/654"⟩, ⟨89, "DU/2019/730"⟩, ⟨89, "DU/2017/2217"⟩, ⟨96, "DU/2004/2135"⟩, ⟨151, "DU/2018/1000"⟩, ⟨151, "DU/2018/1669"⟩, ⟨151, "DU/2019/730"⟩, ⟨151, "DU/2009/417"⟩, ⟨152, "DU/2009/417"⟩, ⟨161, "DU/2004/2135"⟩, ⟨165, "DU/2017/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨24, "DU/2019/993"⟩, ⟨25, "DU/2018/996"⟩, ⟨45, "DU/2018/1510"⟩, ⟨56, "DU/2017/1318"⟩, ⟨80, "DU/2018/2190"⟩, ⟨89, "DU/2019/357"⟩, ⟨161, "DU/2018/1510"⟩, ⟨165, "DU/2018/996"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1078
