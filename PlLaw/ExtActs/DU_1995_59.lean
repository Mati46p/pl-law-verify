import PlLaw.Ext

/-! DU/1995/59: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_59
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1980/82" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1041" => .uchylony
  | "DU/2020/1200" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1135" => .obowiazujacy
  | "DU/2021/1163" => .obowiazujacy
  | "DU/2021/1233" => .uchylony
  | "DU/2021/1540" => .uchylony
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/2076" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2262" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2021/2448" => .obowiazujacy
  | "DU/2021/72" => .obowiazujacy
  | "DU/2021/802" => .obowiazujacy
  | "DU/2022/445" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/2320"⟩, ⟨0, "DU/2021/1135"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1995/59"⟩, ⟨1, "DU/2020/2320"⟩, ⟨1, "DU/2021/1135"⟩, ⟨15, "DU/1997/484"⟩, ⟨18, "DU/2021/1598"⟩, ⟨18, "DU/2021/2076"⟩, ⟨18, "DU/2021/2105"⟩, ⟨18, "DU/2021/2262"⟩, ⟨18, "DU/2021/2328"⟩, ⟨18, "DU/1997/926"⟩, ⟨342, "DU/2020/2320"⟩, ⟨342, "DU/2021/72"⟩, ⟨342, "DU/2021/802"⟩, ⟨342, "DU/2021/1135"⟩, ⟨342, "DU/2021/1163"⟩, ⟨342, "DU/2021/1598"⟩, ⟨342, "DU/2012/1529"⟩, ⟨454, "DU/2012/1529"⟩, ⟨486, "DU/2021/2447"⟩, ⟨486, "DU/2021/2448"⟩, ⟨486, "DU/2008/1505"⟩, ⟨624, "DU/1974/141"⟩, ⟨741, "DU/1989/178"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1200"⟩, ⟨15, "DU/2022/445"⟩, ⟨18, "DU/2021/1540"⟩, ⟨342, "DU/2020/1041"⟩, ⟨486, "DU/2021/1233"⟩, ⟨741, "DU/1980/82"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_59
