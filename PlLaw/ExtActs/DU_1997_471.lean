import PlLaw.Ext

/-! DU/1997/471: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_471
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1969/96" => .uchylony
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1980/111" => .uchylony
  | "DU/1980/26" => .uchylony
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/273" => .uchylony
  | "DU/1982/289" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1983/185" => .uchylony
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/183" => .uchylony
  | "DU/1984/241" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/137" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1986/202" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/107" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/175" => .uchylony
  | "DU/1989/180" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1990/149" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/251" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/128" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/253" => .uchylony
  | "DU/1991/321" => .uchylony
  | "DU/1991/371" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/513" => .uchylony
  | "DU/1991/92" => .obowiazujacy
  | "DU/1992/101" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/53" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/25" => .uchylony
  | "DU/1994/332" => .uchylony
  | "DU/1994/355" => .uchylony
  | "DU/1994/421" => .uchylony
  | "DU/1994/48" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/593" => .obowiazujacy
  | "DU/1994/615" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/368" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/443" => .obowiazujacy
  | "DU/1995/444" => .uchylony
  | "DU/1995/446" => .uchylony
  | "DU/1995/475" => .obowiazujacy
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/700" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/177" => .uchylony
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/199" => .uchylony
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/720" => .obowiazujacy
  | "DU/1996/757" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1997/143" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/124"⟩, ⟨0, "DU/1982/187"⟩, ⟨0, "DU/1983/33"⟩, ⟨0, "DU/1990/206"⟩, ⟨0, "DU/1996/367"⟩, ⟨98, "DU/1982/145"⟩, ⟨98, "DU/1996/496"⟩, ⟨204, "DU/1986/228"⟩, ⟨204, "DU/1987/123"⟩, ⟨204, "DU/1987/186"⟩, ⟨204, "DU/1989/107"⟩, ⟨204, "DU/1990/201"⟩, ⟨204, "DU/1994/593"⟩, ⟨204, "DU/1996/189"⟩, ⟨204, "DU/1996/496"⟩, ⟨204, "DU/1960/168"⟩, ⟨205, "DU/1964/296"⟩, ⟨205, "DU/1965/113"⟩, ⟨205, "DU/1975/234"⟩, ⟨205, "DU/1982/82"⟩, ⟨205, "DU/1982/210"⟩, ⟨205, "DU/1983/33"⟩, ⟨205, "DU/1985/86"⟩, ⟨205, "DU/1987/123"⟩, ⟨205, "DU/1990/198"⟩, ⟨205, "DU/1990/306"⟩, ⟨205, "DU/1990/318"⟩, ⟨205, "DU/1991/24"⟩, ⟨205, "DU/1991/92"⟩, ⟨205, "DU/1991/496"⟩, ⟨205, "DU/1993/53"⟩, ⟨205, "DU/1995/417"⟩, ⟨205, "DU/1996/110"⟩, ⟨205, "DU/1996/189"⟩, ⟨205, "DU/1996/350"⟩, ⟨205, "DU/1996/703"⟩, ⟨205, "DU/1997/270"⟩, ⟨205, "DU/1997/348"⟩, ⟨208, "DU/1982/124"⟩, ⟨208, "DU/1983/203"⟩, ⟨208, "DU/1985/100"⟩, ⟨208, "DU/1987/123"⟩, ⟨208, "DU/1988/135"⟩, ⟨208, "DU/1989/154"⟩, ⟨208, "DU/1989/180"⟩, ⟨208, "DU/1990/198"⟩, ⟨208, "DU/1990/251"⟩, ⟨208, "DU/1990/306"⟩, ⟨208, "DU/1990/422"⟩, ⟨208, "DU/1991/371"⟩, ⟨208, "DU/1992/101"⟩, ⟨208, "DU/1995/443"⟩, ⟨208, "DU/1995/475"⟩, ⟨208, "DU/1996/720"⟩, ⟨208, "DU/1997/31"⟩, ⟨209, "DU/1996/367"⟩, ⟨210, "DU/1996/367"⟩, ⟨214, "DU/1990/198"⟩, ⟨214, "DU/1991/179"⟩, ⟨214, "DU/1993/127"⟩, ⟨214, "DU/1993/212"⟩, ⟨214, "DU/1993/646"⟩, ⟨214, "DU/1994/627"⟩, ⟨214, "DU/1995/310"⟩, ⟨214, "DU/1995/426"⟩, ⟨214, "DU/1995/700"⟩, ⟨214, "DU/1995/713"⟩, ⟨214, "DU/1997/44"⟩, ⟨214, "DU/1997/272"⟩, ⟨214, "DU/1997/348"⟩, ⟨215, "DU/1995/515"⟩, ⟨231, "DU/1982/124"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1986/202"⟩, ⟨0, "DU/1995/17"⟩, ⟨0, "DU/1997/153"⟩, ⟨98, "DU/1989/175"⟩, ⟨204, "DU/1980/26"⟩, ⟨204, "DU/1980/111"⟩, ⟨204, "DU/1982/55"⟩, ⟨204, "DU/1982/289"⟩, ⟨204, "DU/1983/185"⟩, ⟨204, "DU/1984/183"⟩, ⟨204, "DU/1991/442"⟩, ⟨204, "DU/1991/513"⟩, ⟨204, "DU/1995/1"⟩, ⟨204, "DU/1995/368"⟩, ⟨205, "DU/1974/157"⟩, ⟨205, "DU/1974/231"⟩, ⟨205, "DU/1984/241"⟩, ⟨205, "DU/1988/324"⟩, ⟨205, "DU/1989/21"⟩, ⟨205, "DU/1989/175"⟩, ⟨205, "DU/1990/88"⟩, ⟨205, "DU/1990/464"⟩, ⟨205, "DU/1994/509"⟩, ⟨208, "DU/1969/96"⟩, ⟨208, "DU/1982/273"⟩, ⟨208, "DU/1985/138"⟩, ⟨208, "DU/1991/442"⟩, ⟨208, "DU/1994/332"⟩, ⟨208, "DU/1994/615"⟩, ⟨208, "DU/1995/444"⟩, ⟨208, "DU/1996/757"⟩, ⟨208, "DU/1997/449"⟩, ⟨209, "DU/1994/48"⟩, ⟨209, "DU/1995/163"⟩, ⟨209, "DU/1984/241"⟩, ⟨210, "DU/1994/25"⟩, ⟨210, "DU/1994/355"⟩, ⟨210, "DU/1994/421"⟩, ⟨210, "DU/1994/509"⟩, ⟨210, "DU/1995/163"⟩, ⟨210, "DU/1995/406"⟩, ⟨210, "DU/1985/137"⟩, ⟨214, "DU/1988/324"⟩, ⟨214, "DU/1990/149"⟩, ⟨214, "DU/1990/504"⟩, ⟨214, "DU/1991/128"⟩, ⟨214, "DU/1991/321"⟩, ⟨214, "DU/1991/452"⟩, ⟨214, "DU/1991/457"⟩, ⟨214, "DU/1991/460"⟩, ⟨214, "DU/1994/96"⟩, ⟨214, "DU/1995/446"⟩, ⟨214, "DU/1996/177"⟩, ⟨214, "DU/1996/199"⟩, ⟨214, "DU/1997/117"⟩, ⟨214, "DU/1997/369"⟩, ⟨215, "DU/1995/368"⟩, ⟨218, "DU/1997/143"⟩, ⟨218, "DU/1991/253"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_471
