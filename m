Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203676;
	b=LLg2/SbPfkYW7baBx6M6AY0esYY2VQg/OQLWQBgYFoQt4R7Sn1xuGbJnAdpGRUAR5qdE
	 UfsdjHUXbrQ6skBVT5WKUc++KRFzyWMn1IhAb+re78V+PJ2R0USItoxAM9RFHSiuk4Gz+
	 Hl0/ypvDdQbfJhmXsBojaQMLLLuApono9fZbC2DMZ2Q46Flt/y3777Mdg4Y5krLEfiZ0R
	 u9YipdcJBmdxUgG9LlFdPq7peYJv8QUBPft1pVh56wNiAeO/6+T4BEEG1w3XKLsdSWYgB
	 cEv/w+boULF9A6PU11jmuKi1H9vjwOq/GD2swL9my8UuMhwMWbpuiiCqPMTgxtFc6uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203676;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PnilK0+hDtI5rM7XfUz9L4nGmWpc9vgyMi4qFMM4BZ0=;
	b=xZpbF48gFPECOo38ldPwEmw1ITgdMf4wZbmJJSSIoUbTagosGak9Kwp3jxTMqqsPM52r
	 qANecz17wzu6+pmRFyx4PkL7u9zI8I5Vd3bPCJMg1Iu/fX3bPKmH9RxGAzndUwc3QdpE9
	 hC6n9hCwk849wTgd7Be5SCp48KeFjo6jZ+dLkwG9WbGzwnewKSGt25zPrm4hSvwo0iyvH
	 JB6hY5HfTaaNpW2FkKaOkW1mpLYv0J2dQn+L0xzQ/D5mnCC5Vbs4ZUXIYpIIwkG1itPLB
	 3VvY4S78Y1faSNOLjarkjRc0w5R6Z6Cx3GZ9R9vZQEN2gdePb+zWosQcddSwG0c4jlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egql++xQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF6A606A32E
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egql++xQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9701C1F01563;
	Sun, 13 Dec 2026 23:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203676;
	bh=PnilK0+hDtI5rM7XfUz9L4nGmWpc9vgyMi4qFMM4BZ0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=egql++xQggIuAlSdLDF925Q3I62KWTh+HsHwoUGkqjZAU9WcXy7jwDzX92sWMsThT
	 3CO6D773FGsaqrEqN3McEea3sAC/rZNJ1gezO72lBRkomZRkrajEcY6GbAcfJGydBO
	 EEo1ok+eGuzscFA38Rle5ukPzsrohx9RG9b1pOf8iCL7LTRUSjox0urH4bHe5F99K7
	 iiIOKfbG8OClvrGzAwQKxIR6muE02MOk5vEusydr1xSX6YqS2yaUd0AnuhZMrd8JZp
	 W9VYOTf5Ede5kq7jfyhpZQLxwvVz1r53WKVGhZG0jy1MErn+Dt+cPfwO8jfr9XlsCV
	 G09UjA4+yKjrQ==
Message-ID: <sashiko-outbox-267419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/16] lpfc: Prevent refcnt leakage via
 lpfc_els_rsp_rls_acc error exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nigel Kirkland" <nkirkland2304@gmail.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261213233022.89178-9-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
 <20261213233022.89178-9-nkirkland2304@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 23:14:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] lpfc: missing Fixes trailer for lpfc_els_rsp_rls_acc() refcount
  leak fix
--

commit ef9e32cdcf421f8089008a525b43517dd4594391
Author: Nigel Kirkland <nkirkland2304@gmail.com>

> lpfc: Prevent refcnt leakage via lpfc_els_rsp_rls_acc error exit
>
>         Add release of a nodelist reference in an early error
>         exit path from lpfc_els_rsp_rls_acc after a mailbox
>         command failure.
>
> Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>

[Severity: Low]
This fixes a nodelist refcount leak in lpfc_els_rsp_rls_acc() on mailbox
command failure.  Should this include:

  Fixes: 12265f68ae92 ("[SCSI] lpfc 8.3.18: Add support of received ELS com=
mands")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213233022.8917=
8-1-nkirkland2304@gmail.com?part=3D8
