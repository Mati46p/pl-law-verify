import PlLaw.Ext

/-! DU/1994/591: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_591
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1934/502" => .uchylony
  | "DU/1946/321" => .uchylony
  | "DU/1950/312" => .uchylony
  | "DU/1964/94" => .obowiazujacy
  | "DU/1969/95" => .uchylony
  | "DU/1982/146" => .uchylony
  | "DU/1985/142" => .obowiazujacy
  | "DU/1986/72" => .obowiazujacy
  | "DU/1987/181" => .obowiazujacy
  | "DU/1988/326" => .uchylony
  | "DU/1989/10" => .obowiazujacy
  | "DU/1989/148" => .uchylony
  | "DU/1989/21" => .uchylony
  | "DU/1989/22" => .uchylony
  | "DU/1989/442" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1990/344" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1990/98" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/18" => .uchylony
  | "DU/1991/253" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1991/418" => .uchylony
  | "DU/1991/480" => .uchylony
  | "DU/1991/493" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/27" => .uchylony
  | "DU/1992/314" => .uchylony
  | "DU/1992/315" => .uchylony
  | "DU/1992/359" => .uchylony
  | "DU/1992/360" => .uchylony
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/201" => .uchylony
  | "DU/1993/21" => .uchylony
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/344" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/17" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/239" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/344" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/509" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨648, "DU/1993/29"⟩, ⟨649, "DU/1964/94"⟩, ⟨652, "DU/1994/17"⟩, ⟨660, "DU/1985/142"⟩, ⟨660, "DU/1986/72"⟩, ⟨660, "DU/1987/181"⟩, ⟨661, "DU/1993/82"⟩, ⟨661, "DU/1989/10"⟩, ⟨662, "DU/1993/29"⟩, ⟨662, "DU/1993/127"⟩, ⟨662, "DU/1993/646"⟩, ⟨665, "DU/1992/254"⟩, ⟨665, "DU/1994/3"⟩, ⟨665, "DU/1994/163"⟩, ⟨666, "DU/1991/493"⟩, ⟨667, "DU/1994/313"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨648, "DU/1992/360"⟩, ⟨648, "DU/1994/2"⟩, ⟨648, "DU/1994/369"⟩, ⟨648, "DU/1989/22"⟩, ⟨649, "DU/1934/502"⟩, ⟨649, "DU/1946/321"⟩, ⟨649, "DU/1950/312"⟩, ⟨649, "DU/1969/95"⟩, ⟨649, "DU/1988/326"⟩, ⟨649, "DU/1990/98"⟩, ⟨649, "DU/1990/298"⟩, ⟨649, "DU/1991/155"⟩, ⟨649, "DU/1991/418"⟩, ⟨649, "DU/1991/480"⟩, ⟨652, "DU/1990/344"⟩, ⟨652, "DU/1993/21"⟩, ⟨652, "DU/1993/201"⟩, ⟨653, "DU/1993/344"⟩, ⟨653, "DU/1994/344"⟩, ⟨653, "DU/1991/18"⟩, ⟨659, "DU/1989/148"⟩, ⟨659, "DU/1989/442"⟩, ⟨659, "DU/1991/253"⟩, ⟨659, "DU/1991/480"⟩, ⟨659, "DU/1982/146"⟩, ⟨661, "DU/1992/27"⟩, ⟨662, "DU/1992/359"⟩, ⟨662, "DU/1994/369"⟩, ⟨662, "DU/1989/21"⟩, ⟨663, "DU/1990/298"⟩, ⟨663, "DU/1991/253"⟩, ⟨663, "DU/1991/480"⟩, ⟨664, "DU/1990/344"⟩, ⟨665, "DU/1990/385"⟩, ⟨665, "DU/1992/314"⟩, ⟨665, "DU/1994/509"⟩, ⟨667, "DU/1994/239"⟩, ⟨667, "DU/1991/155"⟩, ⟨668, "DU/1991/408"⟩, ⟨668, "DU/1992/315"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_591
