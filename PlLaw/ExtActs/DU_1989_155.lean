import PlLaw.Ext

/-! DU/1989/155: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_155
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1994/324" => .obowiazujacy
  | "DU/1995/479" => .obowiazujacy
  | "DU/1995/480" => .obowiazujacy
  | "DU/1995/481" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2014/1712" => .uchylony
  | "DU/2015/169" => .obowiazujacy
  | "DU/2015/483" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2261" => .obowiazujacy
  | "DU/2022/1435" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/2305" => .uchylony
  | "DU/2022/2616" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1700"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1989/155"⟩, ⟨1, "DU/2022/1700"⟩, ⟨24, "DU/2022/655"⟩, ⟨216, "DU/2020/2261"⟩, ⟨216, "DU/1989/104"⟩, ⟨226, "DU/2015/483"⟩, ⟨226, "DU/1994/324"⟩, ⟨227, "DU/2022/1700"⟩, ⟨227, "DU/1995/479"⟩, ⟨228, "DU/2015/169"⟩, ⟨228, "DU/2022/1700"⟩, ⟨228, "DU/1995/480"⟩, ⟨229, "DU/2022/2616"⟩, ⟨229, "DU/1995/481"⟩, ⟨237, "DU/1990/191"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1435"⟩, ⟨24, "DU/2022/2305"⟩, ⟨227, "DU/2014/1712"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_155
