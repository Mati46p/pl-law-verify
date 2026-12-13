import PlLaw.Ext

/-! DU/2005/1462: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1462
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1933/311" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1984/97" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1991/203" => .uchylony
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1993/431" => .uchylony
  | "DU/1994/535" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/713" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/468" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1999/750" => .uchylony
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/872" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1396" => .uchylony
  | "DU/2002/84" => .uchylony
  | "DU/2003/1002" => .uchylony
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1299" => .uchylony
  | "DU/2003/1504" => .uchylony
  | "DU/2003/198" => .uchylony
  | "DU/2003/2124" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1266" => .uchylony
  | "DU/2004/1694" => .obowiazujacy
  | "DU/2004/1808" => .uchylony
  | "DU/2004/2088" => .uchylony
  | "DU/2004/2268" => .uchylony
  | "DU/2004/2390" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/624" => .obowiazujacy
  | "DU/2004/631" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1066" => .uchylony
  | "DU/2005/1315" => .obowiazujacy
  | "DU/2005/1366" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/1460" => .obowiazujacy
  | "DU/2005/435" => .uchylony
  | "DU/2005/908" => .uchylony
  | "DU/2005/925" => .obowiazujacy
  | "DU/2005/954" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1933/311"⟩, ⟨7, "DU/1983/173"⟩, ⟨10, "DU/1984/97"⟩, ⟨14, "DU/1984/268"⟩, ⟨18, "DU/1985/91"⟩, ⟨29, "DU/1991/31"⟩, ⟨32, "DU/2005/1315"⟩, ⟨32, "DU/2005/1399"⟩, ⟨32, "DU/2005/1460"⟩, ⟨32, "DU/1991/444"⟩, ⟨58, "DU/1994/535"⟩, ⟨61, "DU/1995/78"⟩, ⟨65, "DU/1995/713"⟩, ⟨73, "DU/1997/348"⟩, ⟨79, "DU/2003/1143"⟩, ⟨83, "DU/2005/925"⟩, ⟨83, "DU/1997/602"⟩, ⟨88, "DU/1997/724"⟩, ⟨92, "DU/2004/2703"⟩, ⟨92, "DU/1997/884"⟩, ⟨98, "DU/2000/983"⟩, ⟨98, "DU/2003/2273"⟩, ⟨98, "DU/2004/1694"⟩, ⟨103, "DU/2001/627"⟩, ⟨137, "DU/2001/1371"⟩, ⟨140, "DU/2002/1112"⟩, ⟨141, "DU/2003/721"⟩, ⟨141, "DU/2003/2124"⟩, ⟨141, "DU/2005/954"⟩, ⟨144, "DU/2003/873"⟩, ⟨145, "DU/2003/1143"⟩, ⟨145, "DU/2004/624"⟩, ⟨145, "DU/2005/1366"⟩, ⟨149, "DU/2004/959"⟩, ⟨149, "DU/2004/2703"⟩, ⟨152, "DU/2003/2221"⟩, ⟨158, "DU/2004/593"⟩, ⟨190, "DU/1974/141"⟩, ⟨192, "DU/1974/141"⟩, ⟨199, "DU/1974/141"⟩, ⟨201, "DU/1974/141"⟩, ⟨223, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2002/1396"⟩, ⟨10, "DU/1991/203"⟩, ⟨14, "DU/1993/431"⟩, ⟨18, "DU/1999/750"⟩, ⟨29, "DU/2002/84"⟩, ⟨32, "DU/2005/435"⟩, ⟨44, "DU/1994/96"⟩, ⟨61, "DU/2004/1266"⟩, ⟨65, "DU/2005/1066"⟩, ⟨73, "DU/2003/1504"⟩, ⟨79, "DU/2003/198"⟩, ⟨79, "DU/2004/2390"⟩, ⟨79, "DU/1997/468"⟩, ⟨83, "DU/2005/908"⟩, ⟨88, "DU/2003/1002"⟩, ⟨92, "DU/2004/2268"⟩, ⟨95, "DU/2001/872"⟩, ⟨95, "DU/1998/577"⟩, ⟨120, "DU/2001/628"⟩, ⟨134, "DU/2001/1229"⟩, ⟨137, "DU/2004/2088"⟩, ⟨145, "DU/2004/1001"⟩, ⟨149, "DU/2003/1299"⟩, ⟨149, "DU/2004/1808"⟩, ⟨166, "DU/2004/631"⟩, ⟨170, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1462
