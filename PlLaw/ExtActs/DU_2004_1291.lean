import PlLaw.Ext

/-! DU/2004/1291: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1291
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1995/60" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1999/932" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2000/959" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/937" => .uchylony
  | "DU/2002/1177" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1397" => .uchylony
  | "DU/2002/1800" => .obowiazujacy
  | "DU/2002/363" => .uchylony
  | "DU/2002/694" => .uchylony
  | "DU/2002/84" => .uchylony
  | "DU/2003/148" => .uchylony
  | "DU/2003/1537" => .uchylony
  | "DU/2003/1689" => .uchylony
  | "DU/2003/1840" => .obowiazujacy
  | "DU/2003/1850" => .uchylony
  | "DU/2003/2261" => .obowiazujacy
  | "DU/2003/2271" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨127, "DU/1997/926"⟩, ⟨185, "DU/1994/591"⟩, ⟨208, "DU/1964/296"⟩, ⟨210, "DU/1960/168"⟩, ⟨212, "DU/1991/31"⟩, ⟨213, "DU/1991/350"⟩, ⟨214, "DU/1992/86"⟩, ⟨215, "DU/1994/600"⟩, ⟨221, "DU/2001/1800"⟩, ⟨221, "DU/2002/1271"⟩, ⟨221, "DU/1995/59"⟩, ⟨222, "DU/1995/60"⟩, ⟨226, "DU/1996/561"⟩, ⟨233, "DU/1997/484"⟩, ⟨236, "DU/1997/926"⟩, ⟨241, "DU/1999/932"⟩, ⟨242, "DU/2000/959"⟩, ⟨273, "DU/2002/1800"⟩, ⟨273, "DU/2003/844"⟩, ⟨273, "DU/2003/2271"⟩, ⟨274, "DU/2003/1840"⟩, ⟨302, "DU/2003/1840"⟩, ⟨302, "DU/2003/2261"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨185, "DU/2002/694"⟩, ⟨210, "DU/2000/1071"⟩, ⟨212, "DU/2002/84"⟩, ⟨213, "DU/2000/176"⟩, ⟨214, "DU/2000/654"⟩, ⟨221, "DU/2001/937"⟩, ⟨223, "DU/1996/493"⟩, ⟨226, "DU/2002/1397"⟩, ⟨233, "DU/2003/1689"⟩, ⟨240, "DU/2003/148"⟩, ⟨240, "DU/1998/1014"⟩, ⟨243, "DU/2002/363"⟩, ⟨243, "DU/2002/1177"⟩, ⟨243, "DU/2003/1537"⟩, ⟨299, "DU/2003/1850"⟩, ⟨302, "DU/2002/1177"⟩, ⟨302, "DU/2003/1537"⟩, ⟨302, "DU/2003/1850"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1291
