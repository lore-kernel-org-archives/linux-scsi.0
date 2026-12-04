Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410418;
	b=p7FCg9nnTdkciEaFVXDOxQ+m5OQUV2EBOYXwwxqnLby5lJ7If3crt8a/BhL7daruEKTH
	 L8ozH6jNGKdSGbNs0Kd9I1wPtDmWWluw4KlvZQ7wgGL85Wf7CMwVpP5YzI7EKKhDv5cxI
	 P60kq//hGJYM3xh5bN6tBtIdVWbdM0b/nDjYLko9RyB/ySexjWdYSBGe0CtQwO/JGQtUF
	 wZAUICCKZ//LOhIg1TcqOkg/UQ81O4NDmzeGodohcy1MwmWbhbjA2RpkPFWSdQHonWZ3Z
	 cwolKILmRdcrEpONZB4zXXWmrnoDzpbSZXd1cDyEj/UyQ/gb+a6tjd6JNKkbUJ5rHAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410418;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=50dIE+YWt3zODTpPG6gJxB4MeNqL9smEBmrFLhOCInw=;
	b=ReumdTrY9Qg5Y965NdpHd+p31MfoWZf0zaQXqZv+7g9aPMBflqR/7Ccueo4/dUm9DmS/
	 iT8Tk6uQE5oC3NnHLGKpw1uFll0mR+sbKUAK5TaVvkfsdzFzLpX23HpopKWWB4qBpqQxM
	 7G70QNsIc+EXfzRyi42MQ0l+K446aZDZEgNNyIpHA58kvxZdCJllkzPGRfF0YctQ2yIKF
	 NdRMWdJG9Dmrc1AvLk+C0bKblmdApdxsYlACf/f+mfuBE1lavynscS07tHmx9vBTNpg9X
	 lvlAE2Riwpu5VAok1pYF3DUl++aJ2aHrt62Ojnz3mLBURfLB7wfoYkn5KTLV7vZeGLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z+HojbLW;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EOBvY7qb;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47300606A322
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 18:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47300606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z+HojbLW;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EOBvY7qb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796410417;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=50dIE+YWt3zODTpPG6gJxB4MeNqL9smEBmrFLhOCInw=;
	b=Z+HojbLWdFq/+bgWXBztXYqurjP8u7jWYnlOC1nRxsfq/SPQ9S8ezKPjT+RXbM2Q69v+b8
	4zt6Kv2f3A0W5D6GNwbiXyUsiC/kz+M3a+bXsxZ3ooEratZdIomUBgwi6aYXYo1lb4QYwR
	458IV+Ny7YCJo1z+J1swDvrbiGyBtik=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-508-Du-HZRSYP5OBISYgw2zepw-1; Fri, 4 Dec 2026 18:53:34 +0000
X-MC-Unique: Du-HZRSYP5OBISYgw2zepw-1
X-Mimecast-MFC-AGG-ID: Du-HZRSYP5OBISYgw2zepw_1796410414
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so1160107a91.2
        for <linux-scsi@vger.kernel.org>; Fri, 04 Dec 2026 10:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796410414; x=1797015214; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=50dIE+YWt3zODTpPG6gJxB4MeNqL9smEBmrFLhOCInw=;
        b=EOBvY7qbrulZkgcdoPauakWVTkFIz0M3ug5gxUjJIpWbQmwNJCoFufPH5ZfpxH+FHA
         mbC2scoeXip0XGp4gZsBf+tkpTA8zr+M7I5z4Od+t3GGNDuVtjeBqCJh3aPwJMk6mffW
         AFCwXQtLev0faESDqOkh1O0Tqo9glcRCY5G+vOcLdmaKsumC5PQjAoEr1tSZWsxfwz2S
         BFSxlmKf8a0t4BxxEmgtiW/rAsVh3Oe+4x9H87OIPd5jDv7fsgSSb1ZzNH5fANEIuknN
         uAx1UUUDwqOTuPVziA40hMggJ1kmMeJt48lZxKMibQzZHpAiZbJOjAEsLOf8Z9sf1naw
         kRdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410414; x=1797015214;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50dIE+YWt3zODTpPG6gJxB4MeNqL9smEBmrFLhOCInw=;
        b=iqXNFi+tH6sl/+T+dubouBf01dmIG0OEZnoxdjOM+AqpACHryLfbxB9T6lMZeltgkX
         g4eE89LaiAVM/3SW00M1dD6/OaS+GjiIkKW86+JQ/pBIa5q7vn1QECpgHP5a4XMRtbKC
         oXpgZyVArm0w6scLBUN6kloL+AlecDoS4quvAXlX3s33WXjczIloq/8u6j+YWlZ/+7jf
         aaj8zGKUkwAvA7g3GtXuoQBhj9tXEWqAfgFnDeFhhy/qlS30RV5Uk1AJ8QjPS5ORiWX5
         +fYV4wx6zKJ9IAc4Ywh45N0xljRpICAZtzhO6ECy5k5rFFBZeqo82/HxdJojniQJC4qj
         TKLw==
X-Gm-Message-State: AB4q+uFvUXcyxo1zV6xDgXHnYd2ohORC36Jpi8EW1V1yYaaMXEs8z0UG
	eCQqpmpMBaEHyaWfmS+MUfsAW1N27uBosMgpSNjOgfOFKUqQamjXmJ927Ms+vFfeIiS24KyevNN
	mgslkMENBufn0h8ZmPRsXENKO+kYseInQSrw6K4FwENmbj2dYTnTB+nZLkvurZaYKaJsHgm8=
X-Gm-Gg: AZFdTZdK9sF+AUPMw75+NkfEOgOySv1ltG+/+iGbaqqL1DIRKULSyoCmXPVAnOSSnNc
	uLuM1s89Q5MUD+P6M0GhYBUhpbwZApZC+FPR03dnZgMHh118t1C7QCnIOl5tOjdEWTIG2d+7pUp
	atJokT6oGHvV6ZIP5gv2+rB5zvfvGrd/iWPRJnwijLDs7Xvzv/TGueLTi9nDY1shGrban5cVHbB
	pph69J3U4r4+ibnDlskzskCDo3zQJlxwkSmWlq08Rcb74pCSeP4gSP5cfVYc7NYZqEK72lJCHFz
	cPJj+bcBQWedGFx2Q6NONwR+IrTZcxBjQxANiyW4fu9VvJxKYi0uqyc7lzx0wvBFpBoUUjVnlEW
	SH8sejMovR7/3ulF6iUFJ7o8FjYnporCQ+jn8XdI03vnMPgPMKnJg29hbo9G3pkrJPJEVwCB6El
	sMZfaz+1sR5aYMMwoEkHNRgwCjiQE40JtQsPJL6Ia4FXLIcFda4PCf/FrbayRzH+ZBHuddYUo=
X-Received: by 2002:a17:90b:3804:b0:3a8:32f2:f4a5 with SMTP id 98e67ed59e1d1-3b5e067266fmr2856830a91.53.1796410413421;
        Fri, 04 Dec 2026 10:53:33 -0800 (PST)
X-Received: by 2002:a17:90b:3804:b0:3a8:32f2:f4a5 with SMTP id 98e67ed59e1d1-3b5e067266fmr2856808a91.53.1796410412835;
        Fri, 04 Dec 2026 10:53:32 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168ca65bsm146228a91.4.2026.12.04.10.53.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:53:32 -0800 (PST)
Message-ID: <d70ed6eca0319e3e6d318c702c2e3868d80d5257.camel@redhat.com>
Subject: Re: [PATCH v2] scsi: qla2xxx: Take the port from ISP control/status
From: Laurence Oberman <loberman@redhat.com>
To: Nilesh Javali <njavali@marvell.com>, mkp@kernel.org
Cc: linux-scsi@vger.kernel.org, GR-FC-Storage-Upstream@marvell.com, 
	emilne@redhat.com, jmeneghi@redhat.com, hare@suse.com
Date: Fri, 04 Dec 2026 13:53:27 -0500
In-Reply-To: <20261204050540.738413-1-njavali@marvell.com>
References: <20261204050540.738413-1-njavali@marvell.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-04 at 10:35 +0530, Nilesh Javali wrote:
> Hyper-V DDA forces PCI_INTERRUPT_PIN to 0 and every function to 0, so
> every port picked port 0 NVRAM; pci-hyperv clears the pin at any
> width.
>=20
> Read physical port from passed-through ctrl_status after
> iospace_config:
> 27/28/29 use bits 15:12; 25xx and other FWI2 use bit 15. Skip the
> read
> when ctrl_status is ISP_REG_DISCONNECT (0xffffffff). Override port_no
> from csr when INTx pin is 0; vfio multi-function and ISP8031 FCoE use
> csr for NVRAM while bare metal keeps the valid pin path from
> set_isp_flags(). port_no_from_csrx updates port_no only; portnum
> stays
> PCI_FUNC() from probe for QLA83xx IDC. Port csr probe logs use
> 0x019a/0x019b.
>=20
> Cc: stable@vger.kernel.org
> Fixes: 7268e509b43a ("scsi: qla2xxx: Handle INTx not connected while
> passing through")
> Reported-by: Laurence Oberman <loberman@redhat.com>
> Reported-by: Sashiko <sashiko-dev@google.com>
> Signed-off-by: Nilesh Javali <njavali@marvell.com>
> ---
> =C2=A0drivers/scsi/qla2xxx/qla_dbg.c |=C2=A0 2 +-
> =C2=A0drivers/scsi/qla2xxx/qla_fw.h=C2=A0 |=C2=A0 5 ++-
> =C2=A0drivers/scsi/qla2xxx/qla_os.c=C2=A0 | 75
> ++++++++++++++++++++++++++++++++--
> =C2=A03 files changed, 76 insertions(+), 6 deletions(-)
>=20
> diff --git a/drivers/scsi/qla2xxx/qla_dbg.c
> b/drivers/scsi/qla2xxx/qla_dbg.c
> index 196cfa8f8623..cdf7940eab53 100644
> --- a/drivers/scsi/qla2xxx/qla_dbg.c
> +++ b/drivers/scsi/qla2xxx/qla_dbg.c
> @@ -10,7 +10,7 @@
> =C2=A0 * ----------------------------------------------------------------=
-
> -----
> =C2=A0 * |=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 Level=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 |=C2=A0=C2=A0 Last Value Used=C2=A0 |=C2=A0=C2=A0=C2=A0=C2=A0
> Holes	|
> =C2=A0 * ----------------------------------------------------------------=
-
> -----
> - * | Module Init and Probe=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x0199=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0
> |=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 |
> + * | Module Init and Probe=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x019b=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0
> |=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 |
> =C2=A0 * | Mailbox commands=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x1206=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 0x11a5-
> 0x11ff	|
> =C2=A0 * | Device Discovery=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x2134=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 0x2112-
> 0x2115=C2=A0 |
> =C2=A0 * |=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 | 0x2127-
> 0x2128=C2=A0 |
> diff --git a/drivers/scsi/qla2xxx/qla_fw.h
> b/drivers/scsi/qla2xxx/qla_fw.h
> index 98bc4a57b59b..400088e0a9e7 100644
> --- a/drivers/scsi/qla2xxx/qla_fw.h
> +++ b/drivers/scsi/qla2xxx/qla_fw.h
> @@ -1173,7 +1173,10 @@ struct device_reg_24xx {
> =C2=A0#define CSRX_FLASH_ACCESS_ERROR	BIT_18	/* Flash/NVRAM
> Access Error. */
> =C2=A0#define CSRX_DMA_ACTIVE		BIT_17	/* DMA Active
> status. */
> =C2=A0#define CSRX_DMA_SHUTDOWN	BIT_16	/* DMA Shutdown control
> status. */
> -#define CSRX_FUNCTION		BIT_15	/* Function number. */
> +#define CSRX_FUNCTION		BIT_15	/* 24xx function 0 or 1. */
> +/* Physical port 0-3 on 27xx/28xx/29xx. */
> +#define CSRX_PORT_MASK		(BIT_15 | BIT_14 | BIT_13 | BIT_12)
> +#define CSRX_PORT_SHIFT		12
> =C2=A0					/* PCI-X Bus Mode. */
> =C2=A0#define CSRX_PCIX_BUS_MODE_MASK	(BIT_11|BIT_10|BIT_9|BIT_8)
> =C2=A0#define PBM_PCI_33MHZ		(0 << 8)
> diff --git a/drivers/scsi/qla2xxx/qla_os.c
> b/drivers/scsi/qla2xxx/qla_os.c
> index ef276fbe5f56..232cc3e7a875 100644
> --- a/drivers/scsi/qla2xxx/qla_os.c
> +++ b/drivers/scsi/qla2xxx/qla_os.c
> @@ -2704,6 +2704,68 @@ static struct isp_operations qla29xx_isp_ops =3D
> {
> =C2=A0	.initialize_adapter	=3D qla2x00_initialize_adapter,
> =C2=A0};
> =C2=A0
> +/*
> + * Physical port from the ISP control/status register.
> + *
> + * The register is in the MMIO block mapped by iospace_config (BAR0
> on
> + * 27xx/28xx/29xx, BAR1 on 25xx). Hyper-V does not emulate it, so it
> + * still names the port when DDA presents every function as function
> 0
> + * and forces PCI_INTERRUPT_PIN to 0.
> + *
> + * When PCI_INTERRUPT_PIN reads 0 (vfio, Hyper-V DDA), read the
> physical
> + * port: 27xx/28xx/29xx use ctrl_status[15:12] for port 0-3; the
> bit-15
> + * path sets port_no for 25xx and other FWI2; bits 14:12 are not a
> port
> + * number on 25xx. When the pin is valid, keep port_no from
> set_isp_flags().
> + * portnum stays PCI_FUNC() from probe for IS_QLA83XX IDC.
> + * Read this after
> + * iospace_config() and before qla24xx_reset_risc() writes
> + * ctrl_status. Do not decrement.
> + */
> +static void
> +qla2x00_port_no_from_csrx(struct qla_hw_data *ha)
> +{
> +	struct device_reg_24xx __iomem *reg;
> +	u32 csr, port;
> +	u8 pin =3D 0;
> +
> +	if (!IS_FWI2_CAPABLE(ha) || IS_P3P_TYPE(ha) || !ha->iobase)
> +		return;
> +
> +	pci_read_config_byte(ha->pdev, PCI_INTERRUPT_PIN, &pin);
> +	if (pin)
> +		return;
> +
> +	reg =3D &ha->iobase->isp24;
> +	csr =3D rd_reg_dword(&reg->ctrl_status);
> +	if (csr =3D=3D ISP_REG_DISCONNECT)
> +		return;
> +
> +	if (IS_QLA27XX(ha) || IS_QLA28XX(ha) || IS_QLA29XX(ha)) {
> +		port =3D (csr & CSRX_PORT_MASK) >> CSRX_PORT_SHIFT;
> +		if (port > 3) {
> +			ql_log_pci(ql_log_warn, ha->pdev, 0x019a,
> +			=C2=A0=C2=A0=C2=A0 "port %u from ctrl_status=3D0x%x is out of
> range.\n",
> +			=C2=A0=C2=A0=C2=A0 port, csr);
> +			return;
> +		}
> +		ha->port_no =3D port;
> +		ql_log_pci(ql_log_info, ha->pdev, 0x019b,
> +		=C2=A0=C2=A0=C2=A0 "port %u ctrl_status=3D0x%x replaces the INTx
> pin.\n",
> +		=C2=A0=C2=A0=C2=A0 port, csr);
> +		return;
> +	}
> +
> +	ha->port_no =3D (csr & CSRX_FUNCTION) ? 1 : 0;
> +	if (IS_QLA25XX(ha))
> +		ql_log_pci(ql_log_info, ha->pdev, 0x019b,
> +		=C2=A0=C2=A0=C2=A0 "25xx port %u ctrl_status=3D0x%x replaces the INTx
> pin.\n",
> +		=C2=A0=C2=A0=C2=A0 ha->port_no, csr);
> +	else
> +		ql_log_pci(ql_log_info, ha->pdev, 0x019b,
> +		=C2=A0=C2=A0=C2=A0 "INTx pin is 0; ctrl_status=3D0x%x port=3D%u.\n",
> +		=C2=A0=C2=A0=C2=A0 csr, ha->port_no);
> +}
> +
> =C2=A0static inline void
> =C2=A0qla2x00_set_isp_flags(struct qla_hw_data *ha)
> =C2=A0{
> @@ -2889,7 +2951,13 @@ qla2x00_set_isp_flags(struct qla_hw_data *ha)
> =C2=A0		/* Get adapter physical port no from interrupt pin
> register. */
> =C2=A0		pci_read_config_byte(ha->pdev, PCI_INTERRUPT_PIN,
> &ha->port_no);
> =C2=A0		if (ha->port_no =3D=3D 0) {
> -			/* None of INT[A|B|C|D] may be virtualized
> by vfio */
> +			/*
> +			 * vfio and Hyper-V DDA clear or force the
> pin to 0;
> +			 * PCI_FUNC() is not the physical port on
> quad adapters.
> +			 * 25xx/27xx/28xx/29xx replace port_no from
> +			 * ctrl_status in
> qla2x00_port_no_from_csrx() when
> +			 * the INTx pin reads 0.
> +			 */
> =C2=A0			ha->port_no =3D PCI_FUNC(ha->pdev->devfn);
> =C2=A0		} else if (IS_QLA25XX(ha) || IS_QLA2031(ha) ||
> IS_QLA27XX(ha) ||
> =C2=A0			=C2=A0=C2=A0 IS_QLA28XX(ha) || IS_QLA29XX(ha)) {
> @@ -3256,7 +3324,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const
> struct pci_device_id *id)
> =C2=A0		ha->mr.host_info_resend =3D false;
> =C2=A0		ha->mr.hinfo_resend_timer_tick =3D
> QLAFX00_HINFO_RESEND_INTERVAL;
> =C2=A0	} else if (IS_QLA27XX(ha)) {
> -		ha->portnum =3D PCI_FUNC(ha->pdev->devfn);
> =C2=A0		ha->max_fibre_devices =3D MAX_FIBRE_DEVICES_2400;
> =C2=A0		ha->mbx_count =3D MAILBOX_REGISTER_COUNT;
> =C2=A0		req_length =3D REQUEST_ENTRY_CNT_83XX;
> @@ -3273,7 +3340,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const
> struct pci_device_id *id)
> =C2=A0		ha->nvram_conf_off =3D ~0;
> =C2=A0		ha->nvram_data_off =3D ~0;
> =C2=A0	} else if (IS_QLA28XX(ha)) {
> -		ha->portnum =3D PCI_FUNC(ha->pdev->devfn);
> =C2=A0		ha->max_fibre_devices =3D MAX_FIBRE_DEVICES_2400;
> =C2=A0		ha->mbx_count =3D MAILBOX_REGISTER_COUNT;
> =C2=A0		req_length =3D REQUEST_ENTRY_CNT_83XX;
> @@ -3290,7 +3356,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const
> struct pci_device_id *id)
> =C2=A0		ha->nvram_conf_off =3D ~0;
> =C2=A0		ha->nvram_data_off =3D ~0;
> =C2=A0	} else if (IS_QLA29XX(ha)) {
> -		ha->portnum =3D PCI_FUNC(ha->pdev->devfn);
> =C2=A0		ha->max_fibre_devices =3D MAX_FIBRE_DEVICES_2400;
> =C2=A0		ha->mbx_count =3D MAILBOX_REGISTER_COUNT;
> =C2=A0		req_length =3D REQUEST_ENTRY_CNT_83XX;
> @@ -3327,6 +3392,8 @@ qla2x00_probe_one(struct pci_dev *pdev, const
> struct pci_device_id *id)
> =C2=A0	if (ret)
> =C2=A0		goto iospace_config_failed;
> =C2=A0
> +	qla2x00_port_no_from_csrx(ha);
> +
> =C2=A0	ql_log_pci(ql_log_info, pdev, 0x001d,
> =C2=A0	=C2=A0=C2=A0=C2=A0 "Found an ISP%04X irq %d iobase 0x%p.\n",
> =C2=A0	=C2=A0=C2=A0=C2=A0 pdev->device, pdev->irq, ha->iobase);



Hi Nilesh,

Thanks for v2, it addresses all the review comments.

Tested as a backport on RHEL 9.8 (5.14-based) with 7268e509b43a; the
ISP29xx parts were dropped because RHEL 9 has no 29xx support, the rest
is unchanged.

Hardware: HPE SN1610Q, ISP2281 (28xx), fw 9.06.02, 2 ports.

Bare metal, v2 only:
  No 0x019b message (pin is valid, so the new function returns early).
  port_no 0/1, WWPNs 0x51402ec01736925c / 0x51402ec01736925e,
  unchanged from the stock driver.

Simulated Hyper-V DDA (test-only change forcing PCI_INTERRUPT_PIN and
PCI_FUNC() to 0), v2:
  13:00.0  -019b: port 0 ctrl_status=3D0x2 replaces the INTx pin.
  13:00.1  -019b: port 1 ctrl_status=3D0x1002 replaces the INTx pin.
  port_no 0/1, correct WWPNs, NVRAM valid on both ports.

Without the patch, under the same simulation, both ports get port_no 0
and WWPN 0x51402ec01736925c.

The second port's link was down during these runs because its switch
port had been disabled by the earlier duplicate-WWPN test; port
selection and NVRAM loading happen before link-up and are not affected.

Not covered: 25xx, ISP8031/other FWI2, and a real Hyper-V DDA guest.

Tested-by: Laurence Oberman <loberman@redhat.com>
Reviewed-by: Laurence Oberman <loberman@redhat.com>

Thanks,
Laurence
