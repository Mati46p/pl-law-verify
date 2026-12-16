import PlLaw.Ext

/-! DU/2019/50: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_50
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1987/127" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2017/2006" => .uchylony
  | "DU/2019/1231" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2199" => .uchylony
  | "DU/2019/50" => .obowiazujacy
  | "DU/2019/869" => .uchylony
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1426" => .uchylony
  | "DU/2020/1486" => .obowiazujacy
  | "DU/2020/1526" => .uchylony
  | "DU/2020/2122" => .obowiazujacy
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/443" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/708" => .uchylony
  | "DU/2020/805" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2019/50"⟩, ⟨0, "DU/2020/568"⟩, ⟨0, "DU/2020/695"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2019/50"⟩, ⟨3, "DU/2020/568"⟩, ⟨3, "DU/2020/695"⟩, ⟨8, "DU/2020/568"⟩, ⟨8, "DU/2020/875"⟩, ⟨8, "DU/2005/1111"⟩, ⟨21, "DU/1993/34"⟩, ⟨28, "DU/2020/288"⟩, ⟨28, "DU/1994/83"⟩, ⟨88, "DU/2020/1486"⟩, ⟨88, "DU/1995/439"⟩, ⟨91, "DU/2020/2320"⟩, ⟨91, "DU/2000/1037"⟩, ⟨99, "DU/2005/1111"⟩, ⟨137, "DU/1991/350"⟩, ⟨181, "DU/2020/2377"⟩, ⟨181, "DU/2004/1291"⟩, ⟨184, "DU/2020/1423"⟩, ⟨184, "DU/2020/2122"⟩, ⟨184, "DU/2020/2123"⟩, ⟨184, "DU/2020/2320"⟩, ⟨184, "DU/1997/926"⟩, ⟨229, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2019/2199"⟩, ⟨21, "DU/2020/805"⟩, ⟨28, "DU/2019/1231"⟩, ⟨88, "DU/2020/443"⟩, ⟨91, "DU/2020/1526"⟩, ⟨137, "DU/2020/1426"⟩, ⟨181, "DU/2020/708"⟩, ⟨184, "DU/2020/1325"⟩, ⟨229, "DU/2019/869"⟩, ⟨338, "DU/2017/2006"⟩, ⟨338, "DU/1987/127"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_50
