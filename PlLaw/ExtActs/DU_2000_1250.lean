import PlLaw.Ext

/-! DU/2000/1250: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1250
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1993/598" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨46, "DU/2018/646"⟩, ⟨48, "DU/1960/168"⟩, ⟨104, "DU/2015/1322"⟩, ⟨105, "DU/2021/255"⟩, ⟨111, "DU/2020/2320"⟩, ⟨112, "DU/2018/647"⟩, ⟨124, "DU/2002/1360"⟩, ⟨136, "DU/1960/168"⟩, ⟨236, "DU/2019/1214"⟩, ⟨250, "DU/2019/1214"⟩, ⟨286, "DU/2020/2320"⟩, ⟨325, "DU/2015/1274"⟩, ⟨328, "DU/1960/168"⟩, ⟨338, "DU/2005/565"⟩, ⟨394, "DU/1960/168"⟩, ⟨396, "DU/2010/618"⟩, ⟨396, "DU/2019/534"⟩, ⟨431, "DU/2020/2320"⟩, ⟨464, "DU/1964/93"⟩, ⟨471, "DU/2018/646"⟩, ⟨481, "DU/2001/1148"⟩, ⟨500, "DU/2019/1214"⟩, ⟨511, "DU/2019/1214"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/1997/117"⟩, ⟨524, "DU/1993/598"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1250
