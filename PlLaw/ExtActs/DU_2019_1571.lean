import PlLaw.Ext

/-! DU/2019/1571: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1571
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2018/1559" => .uchylony
  | "DU/2019/1018" => .obowiazujacy
  | "DU/2019/1040" => .uchylony
  | "DU/2019/1043" => .obowiazujacy
  | "DU/2019/1302" => .uchylony
  | "DU/2019/1358" => .obowiazujacy
  | "DU/2019/1421" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/298" => .uchylony
  | "DU/2019/326" => .obowiazujacy
  | "DU/2019/351" => .uchylony
  | "DU/2019/369" => .uchylony
  | "DU/2019/399" => .obowiazujacy
  | "DU/2019/430" => .uchylony
  | "DU/2019/447" => .obowiazujacy
  | "DU/2019/489" => .uchylony
  | "DU/2019/506" => .uchylony
  | "DU/2019/511" => .uchylony
  | "DU/2019/512" => .uchylony
  | "DU/2019/534" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/865" => .uchylony
  | "DU/2019/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/1089"⟩, ⟨243, "DU/2019/1309"⟩, ⟨243, "DU/1990/95"⟩, ⟨244, "DU/2019/1018"⟩, ⟨244, "DU/2019/1309"⟩, ⟨244, "DU/2019/1358"⟩, ⟨244, "DU/2019/1495"⟩, ⟨244, "DU/1992/86"⟩, ⟨245, "DU/2019/1495"⟩, ⟨245, "DU/1994/591"⟩, ⟨248, "DU/1995/59"⟩, ⟨249, "DU/1998/578"⟩, ⟨250, "DU/1998/576"⟩, ⟨251, "DU/2019/326"⟩, ⟨251, "DU/2019/730"⟩, ⟨251, "DU/2019/875"⟩, ⟨251, "DU/2006/1119"⟩, ⟨254, "DU/2019/399"⟩, ⟨254, "DU/2019/447"⟩, ⟨254, "DU/2019/534"⟩, ⟨254, "DU/2006/1592"⟩, ⟨257, "DU/2007/331"⟩, ⟨258, "DU/2019/1309"⟩, ⟨258, "DU/2016/2259"⟩, ⟨267, "DU/2019/1043"⟩, ⟨267, "DU/2019/1495"⟩, ⟨267, "DU/1974/141"⟩, ⟨268, "DU/1974/141"⟩, ⟨269, "DU/2019/730"⟩, ⟨269, "DU/2008/1505"⟩, ⟨280, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1421"⟩, ⟨243, "DU/2019/506"⟩, ⟨244, "DU/2019/865"⟩, ⟨245, "DU/2019/351"⟩, ⟨248, "DU/2019/489"⟩, ⟨249, "DU/2019/511"⟩, ⟨250, "DU/2019/512"⟩, ⟨251, "DU/2019/298"⟩, ⟨254, "DU/2019/430"⟩, ⟨257, "DU/2019/369"⟩, ⟨258, "DU/2019/1302"⟩, ⟨267, "DU/2019/1040"⟩, ⟨269, "DU/2018/1559"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1571
