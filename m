Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203629;
	b=hqnCiYRftI5NQIw/PGIizYyWh4WyrMEbGjEQ2rE9m14BOjdyuWTZKBRqXTM3NJAi5BZx
	 J9FqSF+KLjM5iYjf3h+fO67siBVGOVfNBwzPchxISIs8cIg/XzPRuj7ZktnPbJNhxzRDW
	 gH9H61y31mc9f2q+a9qzr4DuvkjZifVl01ozdQUFePKzYyLfTt9s/QQ1k1aKdt3+ygN9e
	 LMt/Wa2mzwiyzxz6H95VtUcwpLvj9XHN01Xj7PcusRLTABt01glZvQG6y1qeWKNG58aqX
	 m2cT5v3F63QQmGaf1hjxMyAYfrJ58xslGysCLb5NSPcJiG/9bL6oddtvSB1FLeHk60Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A2oaEDSG6Wp0L5NyUgzonHLssABBzw5WsQ1dgiv2oOE=;
	b=d5SZLbgqsUDUjOBKazx7e7l3xE7ZYTdl7/CbCaF/6JipBjxz6V+2u5u4a31F6Xz0hJe9
	 bqgiaqNK1j24+Lj0NW4BcBBxxMCx244X8HoYNI4WvbhKzgeBJ311UFcLU0GPbdMHaoNi3
	 G7B1lF96L2xLSuTDXoUFtcsPkV3yxPmJlSJIcRuIQAVguOqPYkh5X52q+l8H6xqC+7JvU
	 EANHUcXTqwEBFLvyED2aNgdhrQbXKJNEyMCStKza6e78/JfrFzjtPOrVjTQ6n+QIj/oRy
	 7fMbYTKnMqZLUj1Fd98FjWv9oQ9DpGN4T4nI2J+Hs39bVbZxxjo7rWJiyC4jUsdM5cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvHWyTek;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFB3606A31D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvHWyTek
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB7691F01562;
	Sun, 13 Dec 2026 23:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203629;
	bh=A2oaEDSG6Wp0L5NyUgzonHLssABBzw5WsQ1dgiv2oOE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NvHWyTekE9yw2wkA9iGnlYkBLEWxjDv2rIJUb/zDO/Fouy4od55WLZgAF5Lg8yOEA
	 9mo4BCBzxnkNRn4wFNanmj48wXXSbbKxT8WNx9Nr2Qm49VgYLZoGX1qV+Fa4Fa1Gh4
	 BHecfhMfb2IT8ogpVZjo7upiAgBBX0wbLmE7WGu/sJxp0wyWbNzJF36XCIMQxFuUG3
	 blGE+rPVuIAZIzITdXiHhZBWC+U1dGZiMjFWmWY2hzdat6JsoXqZXLNZ79LIfIqs1L
	 Z44qKxJxEVb+XWaYQlhyQyXlBYf7dyJP6N0gB7qPJDo0iC0okgXD+CNiKPOcBcG7/t
	 cZ706YUIyfUtQ==
Message-ID: <sashiko-outbox-267417@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/16] lpfc: Remove RPL ELS handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nigel Kirkland" <nkirkland2304@gmail.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261213233022.89178-5-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
 <20261213233022.89178-5-nkirkland2304@gmail.com>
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
Date: Sun, 13 Dec 2026 23:13:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] scsi: lpfc: missing Fixes trailer for RPL ELS buffer overrun fix
- [Low] scsi: lpfc: dead RPL definitions and elsRcvRPL counter left in
  headers
--

commit 9197aa851eb39fb0f60ecc1bea8cd7f581963539
Author: Nigel Kirkland <nkirkland2304@gmail.com>

> lpfc: Remove RPL ELS handling
>
>         A potential malicious sender of an RPL frame that sets the
>         maximum size field such that a later memcpy using that same
>         maximum size field may cause a buffer overrun in
>         lpfc_els_rsp_rpl_acc.
>
>         Remove support for the obsolete Read Port List (RPL) ELS.
>         Respond with LS_RJT if RPL RPL is received.
>
>         Update Log message 0115 with "unsupported" in place of
>         "unknown", and change printk severity level to KERN_NOTICE
>         instead of KERN_ERR.
>
> Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>

[Severity: Low]
This fixes a buffer overrun in lpfc_els_rsp_rpl_acc().  Should this
include:

  Fixes: 7bb3b137abf2 ("[SCSI] lpfc 8.1.2: Handling of ELS commands RRQ, RP=
S, RPL and LIRR correctly")

> diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
> index a47e4c2eb7950..8e50d81d5580a 100644
> --- a/drivers/scsi/lpfc/lpfc_els.c
> +++ b/drivers/scsi/lpfc/lpfc_els.c

[ ... ]

> @@ -10773,17 +10623,6 @@ lpfc_els_unsol_buffer(struct lpfc_hba *phba, str=
uct lpfc_sli_ring *pring,
>  			lpfc_disc_state_machine(vport, ndlp, NULL,
>  					NLP_EVT_DEVICE_RM);
>  		break;
> -	case ELS_CMD_RPL:
> -		lpfc_debugfs_disc_trc(vport, LPFC_DISC_TRC_ELS_UNSOL,
> -			"RCV RPL:         did:x%x/ste:x%x flg:x%lx",
> -			did, vport->port_state, ndlp->nlp_flag);
> -
> -		phba->fc_stat.elsRcvRPL++;
> -		lpfc_els_rcv_rpl(vport, elsiocb, ndlp);
> -		if (newnode)
> -			lpfc_disc_state_machine(vport, ndlp, NULL,
> -					NLP_EVT_DEVICE_RM);
> -		break;
>  	case ELS_CMD_RNID:

[Severity: Low]
Should the now-unused RPL definitions also be removed?  With
lpfc_els_rsp_rpl_acc(), lpfc_els_rcv_rpl(), and this case gone,
elsRcvRPL in struct lpfc_stats (drivers/scsi/lpfc/lpfc.h) and
ELS_CMD_RPL, RPL, PORT_NUM_BLK, and RPL_RSP in
drivers/scsi/lpfc/lpfc_hw.h have no remaining users.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213233022.8917=
8-1-nkirkland2304@gmail.com?part=3D4
