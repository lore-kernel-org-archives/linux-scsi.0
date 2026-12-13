Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203851;
	b=Fwnyruo3kb9M8C5OBtqIyVwb20OvbnfRDM/lB+Eoa0E6hAp38EEgpKa+bLPAU14lE0tt
	 /6uSBI0rpArFXSUaGxGsK1yafTwl9BoeEyKqagXgb/I9OcmvgwgFqjbQlYSfWtzn6HUKy
	 Ygc8BJWO9cPvXKno5su2LZ/1cNV++t2m0Oj1WCJKAAWXO8oe5JVazfw6BBR/vaxo0KYLx
	 0Ju0d99nPBbKl4Lcn3DBiRSQ3lYD3cIdU7FyGa3GNYK6NQN0BvJ63CezqompKhoT5jcl5
	 B2GK8NmQmZqzOemhcYVY+fLsupvMwoF5+d7xGM+cCxbXcIHFFOb649q+Qu/SdGYLRuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LSWOHvGcsbge+ulis8lEcNUo5wUptUV/vjGIuvZX1CE=;
	b=5pZtpR2vfsoSKfkorRH3qZCzgKKt/jCGJsjcLEvWbNxBV/32i1cBOoYWwx6JoJII7oym
	 QQ0P0B9XGdjyqznAXJcvwZzBMIxlD5008uRAukVxB3A08lZAgoEfevDNGZn9Utc+3Dfjg
	 9N6/JGV5a8QB32GZCgfLZr1OzBpmj3pb20fin7i8Km2/GJZ4et4pW57E855hbQC3TC2JQ
	 n2oCULTf3fwJSNJWa1/hnDha/U6Svckd+36/WwdU9f0xYSLpXP2V7+hPFrmk/SI+n3pPv
	 PPMHIoL5gc6HqIChKhwqQkKyK99SPJqNy5pgFgsvJ74mzYb6Sk/fVffSOo/akZ+DVPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOKohFtL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B901E606A680
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOKohFtL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 765641F00936;
	Sun, 13 Dec 2026 23:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203851;
	bh=LSWOHvGcsbge+ulis8lEcNUo5wUptUV/vjGIuvZX1CE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=GOKohFtLFGTctedjHJ2RrTpHGpZjmc/5sGPn7Xq6a7cjMusvgd7PX8FCYGuj0DWWt
	 oj9Ms/A4+VegFBOF6BbvO+xQDno4mUI8JVAMnsNYyIgTzoPRCv2WK1HGsBX443yR+1
	 /Nwm/xH3ieMUmHm92HJG0qiq7Khw7onA8JpVsXpfakJ5PL5nDRT29LwFkJDBEtfKEt
	 pZ759K1brZwM8UrN319X9BRS/oTfkIzOlCKv181x8Oyi6Wkjf+xpMjs9aao7Y0T2e6
	 fWYNPNjjLFJMGl99jwkTc/gWWBadBQMAV4jPXCVxjmTEC31fFU0fTkfJO5Foc+sy3A
	 wJJpcfsrI1I+A==
Message-ID: <sashiko-outbox-267428@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/16] lpfc: Remove VMID DALLAPP_ID command handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nigel Kirkland" <nkirkland2304@gmail.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261213233022.89178-11-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
 <20261213233022.89178-11-nkirkland2304@gmail.com>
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
Date: Sun, 13 Dec 2026 23:17:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: lpfc: FC_ALLOW_VMID flag left unused after DALLAPP_ID
  removal
--

commit 1f64b0f3668fe4f3443a65fc6ef08f9c25473df6
Author: Nigel Kirkland <nkirkland2304@gmail.com>

lpfc: Remove VMID DALLAPP_ID command handling

This commit removes the unused SLI_CTAS_DALLAPP_ID VMID command handling,
its protocol definitions, and the FC_DEREGISTER_ALL_APP_ID load flag.

> diff --git a/drivers/scsi/lpfc/lpfc.h b/drivers/scsi/lpfc/lpfc.h
> index b67ea1730dcf0..433eb89f3a9a7 100644
> --- a/drivers/scsi/lpfc/lpfc.h
> +++ b/drivers/scsi/lpfc/lpfc.h
> @@ -605,7 +605,6 @@ enum lpfc_load_flag {
>  	FC_UNLOADING,			/* HBA in process of unloading drvr */
>  	FC_ALLOW_FDMI,			/* port is ready for FDMI requests */
>  	FC_ALLOW_VMID,			/* Allow VMID I/Os */
> -	FC_DEREGISTER_ALL_APP_ID	/* Deregister all VMIDs */
>  };
> =20
>  struct lpfc_vport {

[Severity: Low]
Should FC_ALLOW_VMID be removed here as well?  Deleting the
SLI_CTAS_DALLAPP_ID case in lpfc_cmpl_ct_cmd_vmid() removes the only
remaining reference to FC_ALLOW_VMID in the tree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213233022.8917=
8-1-nkirkland2304@gmail.com?part=3D10
