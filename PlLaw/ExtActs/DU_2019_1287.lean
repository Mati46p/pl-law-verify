import PlLaw.Ext

/-! DU/2019/1287: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1287
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/949" => .obowiazujacy
  | "DU/2018/1530" => .uchylony
  | "DU/2018/1900" => .uchylony
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/2193" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2432" => .obowiazujacy
  | "DU/2018/967" => .uchylony
  | "DU/2019/341" => .uchylony
  | "DU/2019/525" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/622" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2245"⟩, ⟨0, "DU/2019/730"⟩, ⟨0, "DU/1982/19"⟩, ⟨50, "DU/2018/2161"⟩, ⟨50, "DU/2018/2193"⟩, ⟨50, "DU/2018/2245"⟩, ⟨50, "DU/2019/525"⟩, ⟨53, "DU/2011/151"⟩, ⟨56, "DU/2018/2245"⟩, ⟨56, "DU/2019/60"⟩, ⟨56, "DU/2011/814"⟩, ⟨72, "DU/2017/60"⟩, ⟨72, "DU/2017/949"⟩, ⟨72, "DU/2017/2203"⟩, ⟨72, "DU/2018/2245"⟩, ⟨73, "DU/2017/2203"⟩, ⟨73, "DU/2018/2245"⟩, ⟨79, "DU/2018/2245"⟩, ⟨79, "DU/2018/2432"⟩, ⟨79, "DU/2019/534"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/967"⟩, ⟨50, "DU/2018/1530"⟩, ⟨50, "DU/2003/1966"⟩, ⟨53, "DU/2019/341"⟩, ⟨53, "DU/2019/622"⟩, ⟨56, "DU/2018/1900"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1287
