import PlLaw.Ext

/-! DU/2019/694: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_694
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2015/1712" => .obowiazujacy
  | "DU/2017/1858" => .uchylony
  | "DU/2017/570" => .uchylony
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1355" => .uchylony
  | "DU/2018/1499" => .obowiazujacy
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1958" => .uchylony
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/2193" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2227" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2018/800" => .uchylony
  | "DU/2019/534" => .obowiazujacy
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/648" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/648"⟩, ⟨36, "DU/1997/926"⟩, ⟨45, "DU/2018/2192"⟩, ⟨45, "DU/2018/2193"⟩, ⟨45, "DU/2018/2227"⟩, ⟨45, "DU/2018/2354"⟩, ⟨45, "DU/1999/930"⟩, ⟨48, "DU/2015/1712"⟩, ⟨51, "DU/2018/1499"⟩, ⟨74, "DU/2018/2215"⟩, ⟨74, "DU/2018/2243"⟩, ⟨74, "DU/2018/2244"⟩, ⟨74, "DU/2004/1546"⟩, ⟨78, "DU/2018/1000"⟩, ⟨78, "DU/2018/1544"⟩, ⟨78, "DU/2018/1669"⟩, ⟨78, "DU/2019/60"⟩, ⟨78, "DU/2019/534"⟩, ⟨78, "DU/2005/565"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/648"⟩, ⟨36, "DU/2018/800"⟩, ⟨45, "DU/2018/1958"⟩, ⟨48, "DU/2017/1858"⟩, ⟨74, "DU/2018/1355"⟩, ⟨78, "DU/2017/570"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_694
