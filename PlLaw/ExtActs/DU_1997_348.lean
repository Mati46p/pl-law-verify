import PlLaw.Ext

/-! DU/1997/348: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_348
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/256" => .uchylony
  | "DU/1954/135" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/52" => .uchylony
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1984/96" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1986/70" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1987/180" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/195" => .uchylony
  | "DU/1988/324" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1990/149" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1990/89" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/127" => .uchylony
  | "DU/1991/128" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/18" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/28" => .uchylony
  | "DU/1991/321" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1991/446" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/250" => .uchylony
  | "DU/1993/344" => .uchylony
  | "DU/1993/50" => .uchylony
  | "DU/1993/53" => .obowiazujacy
  | "DU/1993/629" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/118" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1994/384" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/418" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/601" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/685" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1995/390" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/601" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1995/700" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/177" => .uchylony
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/199" => .uchylony
  | "DU/1996/33" => .uchylony
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/621" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/74" => .uchylony
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1996/496"⟩, ⟨6, "DU/1987/180"⟩, ⟨6, "DU/1995/515"⟩, ⟨6, "DU/1996/110"⟩, ⟨6, "DU/1996/496"⟩, ⟨24, "DU/1996/261"⟩, ⟨24, "DU/1996/496"⟩, ⟨24, "DU/1996/622"⟩, ⟨24, "DU/1997/43"⟩, ⟨24, "DU/1990/95"⟩, ⟨196, "DU/1960/168"⟩, ⟨198, "DU/1964/296"⟩, ⟨298, "DU/1990/198"⟩, ⟨298, "DU/1991/179"⟩, ⟨298, "DU/1993/127"⟩, ⟨298, "DU/1993/212"⟩, ⟨298, "DU/1993/646"⟩, ⟨298, "DU/1994/627"⟩, ⟨298, "DU/1995/310"⟩, ⟨298, "DU/1995/426"⟩, ⟨298, "DU/1995/700"⟩, ⟨298, "DU/1995/713"⟩, ⟨298, "DU/1997/44"⟩, ⟨298, "DU/1997/272"⟩, ⟨349, "DU/1964/296"⟩, ⟨349, "DU/1965/113"⟩, ⟨349, "DU/1975/234"⟩, ⟨349, "DU/1982/82"⟩, ⟨349, "DU/1982/210"⟩, ⟨349, "DU/1983/33"⟩, ⟨349, "DU/1985/86"⟩, ⟨349, "DU/1987/123"⟩, ⟨349, "DU/1990/198"⟩, ⟨349, "DU/1990/306"⟩, ⟨349, "DU/1990/318"⟩, ⟨349, "DU/1991/24"⟩, ⟨349, "DU/1991/92"⟩, ⟨349, "DU/1991/496"⟩, ⟨349, "DU/1993/53"⟩, ⟨349, "DU/1995/417"⟩, ⟨349, "DU/1996/110"⟩, ⟨349, "DU/1996/189"⟩, ⟨349, "DU/1996/350"⟩, ⟨349, "DU/1996/703"⟩, ⟨349, "DU/1997/270"⟩, ⟨356, "DU/1990/198"⟩, ⟨356, "DU/1994/536"⟩, ⟨356, "DU/1996/496"⟩, ⟨357, "DU/1991/464"⟩, ⟨357, "DU/1993/212"⟩, ⟨357, "DU/1994/388"⟩, ⟨357, "DU/1995/486"⟩, ⟨357, "DU/1996/496"⟩, ⟨357, "DU/1996/775"⟩, ⟨357, "DU/1997/24"⟩, ⟨357, "DU/1997/44"⟩, ⟨360, "DU/1990/198"⟩, ⟨360, "DU/1991/179"⟩, ⟨360, "DU/1993/127"⟩, ⟨360, "DU/1993/212"⟩, ⟨360, "DU/1993/646"⟩, ⟨360, "DU/1994/627"⟩, ⟨360, "DU/1995/310"⟩, ⟨360, "DU/1995/426"⟩, ⟨360, "DU/1995/700"⟩, ⟨360, "DU/1995/713"⟩, ⟨360, "DU/1997/44"⟩, ⟨360, "DU/1997/272"⟩, ⟨363, "DU/1994/591"⟩, ⟨363, "DU/1995/601"⟩, ⟨363, "DU/1995/640"⟩, ⟨363, "DU/1996/496"⟩, ⟨363, "DU/1996/621"⟩, ⟨374, "DU/1987/180"⟩, ⟨374, "DU/1988/132"⟩, ⟨374, "DU/1989/192"⟩, ⟨374, "DU/1990/89"⟩, ⟨374, "DU/1990/198"⟩, ⟨381, "DU/1987/180"⟩, ⟨381, "DU/1988/132"⟩, ⟨381, "DU/1989/192"⟩, ⟨381, "DU/1990/89"⟩, ⟨381, "DU/1990/198"⟩, ⟨385, "DU/1987/180"⟩, ⟨385, "DU/1988/132"⟩, ⟨385, "DU/1989/192"⟩, ⟨385, "DU/1990/89"⟩, ⟨385, "DU/1990/198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/1994/96"⟩, ⟨6, "DU/1986/70"⟩, ⟨6, "DU/1991/28"⟩, ⟨6, "DU/1994/418"⟩, ⟨24, "DU/1996/74"⟩, ⟨298, "DU/1988/324"⟩, ⟨298, "DU/1990/149"⟩, ⟨298, "DU/1990/504"⟩, ⟨298, "DU/1991/128"⟩, ⟨298, "DU/1991/321"⟩, ⟨298, "DU/1991/452"⟩, ⟨298, "DU/1991/457"⟩, ⟨298, "DU/1991/460"⟩, ⟨298, "DU/1994/96"⟩, ⟨298, "DU/1995/446"⟩, ⟨298, "DU/1996/177"⟩, ⟨298, "DU/1996/199"⟩, ⟨298, "DU/1997/117"⟩, ⟨307, "DU/1993/250"⟩, ⟨307, "DU/1994/96"⟩, ⟨349, "DU/1974/157"⟩, ⟨349, "DU/1974/231"⟩, ⟨349, "DU/1984/241"⟩, ⟨349, "DU/1988/324"⟩, ⟨349, "DU/1989/21"⟩, ⟨349, "DU/1989/175"⟩, ⟨349, "DU/1990/88"⟩, ⟨349, "DU/1990/464"⟩, ⟨349, "DU/1994/509"⟩, ⟨356, "DU/1988/195"⟩, ⟨356, "DU/1991/442"⟩, ⟨356, "DU/1993/50"⟩, ⟨356, "DU/1982/52"⟩, ⟨357, "DU/1991/127"⟩, ⟨357, "DU/1991/446"⟩, ⟨357, "DU/1993/629"⟩, ⟨357, "DU/1994/96"⟩, ⟨357, "DU/1994/118"⟩, ⟨357, "DU/1994/384"⟩, ⟨357, "DU/1994/415"⟩, ⟨357, "DU/1994/601"⟩, ⟨357, "DU/1996/33"⟩, ⟨357, "DU/1996/405"⟩, ⟨357, "DU/1985/99"⟩, ⟨360, "DU/1988/324"⟩, ⟨360, "DU/1990/149"⟩, ⟨360, "DU/1990/504"⟩, ⟨360, "DU/1991/128"⟩, ⟨360, "DU/1991/321"⟩, ⟨360, "DU/1991/452"⟩, ⟨360, "DU/1991/457"⟩, ⟨360, "DU/1991/460"⟩, ⟨360, "DU/1994/96"⟩, ⟨360, "DU/1995/446"⟩, ⟨360, "DU/1996/177"⟩, ⟨360, "DU/1996/199"⟩, ⟨360, "DU/1997/117"⟩, ⟨363, "DU/1993/344"⟩, ⟨363, "DU/1994/344"⟩, ⟨363, "DU/1994/685"⟩, ⟨363, "DU/1995/390"⟩, ⟨363, "DU/1996/402"⟩, ⟨363, "DU/1996/647"⟩, ⟨363, "DU/1991/18"⟩, ⟨374, "DU/1984/96"⟩, ⟨381, "DU/1984/96"⟩, ⟨384, "DU/1954/135"⟩, ⟨384, "DU/1950/256"⟩, ⟨385, "DU/1984/96"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_348
