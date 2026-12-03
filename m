Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304293;
	b=QIvac6kqT1E5Q4JTazvDtffzdsZpcs/TI+mL/qWPdU2oSWFEujfOlqoYw5FMHh0lsCPr
	 XCnpzraMGp9KyTvjj0W4TUIXUIJOwlJ7ZPuipaPGxXN3fudFKSj4ynHfqmeggEJxu3YjQ
	 hQieZQK5v+xwhFBdo3EZkNZwVMfgQrl8Auj56lFLoQVIKrgkbjHcHZPCn7e2md3Mvaj8o
	 IXH4yVtuHQOH0jHV1ytNhZ1sfKVRM5Uzd9WTKvN9gOuifnBf1D1VJbmGGRraNCMqJ94TN
	 fSjNypMOLd9D5Mb2WC9UPfywobqZ0xDah7agNMEAKMPj6y/N5YhoE/X5CsulJw9/dhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304293;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=vACkGYkuHk0dbQYKUE3HhnHFeaTy1zl+O9fSiDR2O0A=;
	b=anE2WiklKmkXHPbHLmwC/qRMJ30t8rlfOa+qVJDsXtsvajm/mnS9L4gXRIHaoFIbWq9T
	 rtM7mVCEzqjMtUg4eC1fStyHzhIVxIgGgSJb1XajMqda5H3jmoOOsJ0C5DVLkffD4b8rD
	 qFAJerJ6OSdtGlAxZbZRz13UVBKW8LRAGT95mKagJreiabpX8Nh3+rGAUB3pmNWSM1x30
	 BfW5uoZznfBFaAtAtzSxZUC/x2E+Jmpkbj1pfgzuLPkCv7ra2Oj8BjtE1M2iFxVSuWOzO
	 ZXrQHftrXB8Uaq5RPIirL3yIWcQOzpmU5qO27QntpZfUCJXDphrmJJHhUwsEgzl5sOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WP0w1vIT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=J9i7yAba;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B720F606A33B
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 13:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B720F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WP0w1vIT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=J9i7yAba
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796304291;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vACkGYkuHk0dbQYKUE3HhnHFeaTy1zl+O9fSiDR2O0A=;
	b=WP0w1vITxrHjhFreY7NHUI5n18ZidOgyU2J6lgKZgQnZWw4afpT2mvhZIG2Xz9aZ8Mg6F0
	v+QGsm3DQcUniv6nYECNhxCImbc5NoVw5bHwnn6yDFyXTiHjizMTHl8Y+teQ/XPxAHxdLL
	K7qi3xPuCPiCnM2kcRNXbbwFYeIwgBM=
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-391-lI_ro4CFM3eSMCS7nftxiQ-1; Thu, 3 Dec 2026 13:24:49 +0000
X-MC-Unique: lI_ro4CFM3eSMCS7nftxiQ-1
X-Mimecast-MFC-AGG-ID: lI_ro4CFM3eSMCS7nftxiQ_1796304289
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3f3e256e8so13153828a91.2
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 05:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796304288; x=1796909088; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vACkGYkuHk0dbQYKUE3HhnHFeaTy1zl+O9fSiDR2O0A=;
        b=J9i7yAbaBqyULWwqFXKVpzCZQRvaZXY3hG5dVYWHgkx8DMnMqGA+WqUUHYww+rdn4y
         eDzaRTiaIndMnK2Ud2W0pb1X2zb3PnNi2gFtjbeu3jJDeCs/6XRJI0Bn+eeafFwV+nuV
         3e7rwmd+KnD6+GOP5DFJMvDWW851qtXJObB1LRDU+4IizaP/0HeHR/XpM0u6HOz6dgE6
         W7Ia+vnsAGpORdtkfmH3dvbLB5oFaqW29tRsBPnRHWBmBdj3MvO41ILpKMqw+IzVL7MN
         mfKyPuC1zW4HvHIHiDtNARelFHBldxQyiGSJYis0QulFvT7gBv3XXvoKQ2KQp/Bmh/IF
         a7lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304288; x=1796909088;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vACkGYkuHk0dbQYKUE3HhnHFeaTy1zl+O9fSiDR2O0A=;
        b=C/7omxbH9wQR3DZxYVottEM7UlTroflTpQl6Gvv7cTpkoQ8NHiBR//ygYBgVvkM2iZ
         pz0tHzyet6whfs2zZHxVdrOJD4Wt8y89Jw9JP+MMWIN2Rn/qJavTpZ4/j5oaTNVTfpka
         fLMob75iW4KSAp/8M6jxwJhHw2NHVqI0SKKfzgFCkpSxIV421M3a+mag1rSvgiJgcIj9
         JOVU+1amZ9yNGzIjZQ4ynoEucOg1pvsX4p+HEKMnvBh0bEEQ2EjnQ+dWXtZ+FD3sX6oq
         sMT0zIYvAn5UZD1pe5ZSTxgjETILXjCwKAg+Ju3PQUOuWu3WO1KhfDFAC0IehmZ8SHGy
         cAMQ==
X-Gm-Message-State: APuU4Z9DPsWqO9w4CvqsR9kccSex+6pAWwDzxmlfD+kKyk44Wl+kj7xS
	TDsTihN78VZeeOSgA/DmaYnNhjCfZDMHmEQWo0UMKVZ6SwJ3Pu/F1Y5AWSuHCOo4VHZrNYUWGgY
	zYK84qoGVtwRegTgGcLdj0Bn58x9SOs+UpsH4Z81l00VHk24dL2u0cNGmSJsVWVs=
X-Gm-Gg: AZFdTZfhWlXGIxz099tIzFL6RxYz300druylT8HZlLFfIqKKrzffX+9U5xj37NM8c9f
	kyVgj/zN0JFPj8hPltSJF+ANKNdDu7i7cKWM0Xc02c/nGw2Gfy+Neou2zYL5oz7KASay19Br5Fs
	VPERpf41FOQ1xOKenXrC/u90UTsX4SxzxcW8CzOt9Fv5w/srS9o5VyjObWZA0kUiRrbrnkiw9AU
	ZrWtyESXGexwMe3jz5bJ0RAsnIRDvLEzcTnfTjrlEeMEP6sPE32UfoZpfVzWLDYqdFXvzDEMXkr
	KeJnJhH7l5+VjuLtYWqzfJRQTj5YKXgUHKDugleiKtDzbQWmiS7BrKdm0P0dJ9qz/5VC9ZpECth
	BxvkrfJ1lSaeJSlneqrCx0uqr8c2wOs2N8L+or3QdSDdWgJLK0EK1GKqhCssNS9E+QSYojGuilv
	UtF5oIDgECyQDh9vLyTEoBlwuEDE/3fXYM1PYTZyh7ymVRlCYW1Ertpv+acdOyGne9tqkdk1s=
X-Received: by 2002:a17:90b:1d03:b0:3ab:31e6:12fc with SMTP id 98e67ed59e1d1-3b41c5574f0mr44719759a91.0.1796304288455;
        Thu, 03 Dec 2026 05:24:48 -0800 (PST)
X-Received: by 2002:a17:90b:1d03:b0:3ab:31e6:12fc with SMTP id 98e67ed59e1d1-3b41c5574f0mr44719735a91.0.1796304287749;
        Thu, 03 Dec 2026 05:24:47 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm33827823a91.4.2026.12.03.05.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:24:46 -0800 (PST)
Message-ID: <171b7a097e9a2ce78ea2739ffd9fe9c32a2118cc.camel@redhat.com>
Subject: Re: [PATCH] scsi: qla2xxx: Take the port from ISP control/status
From: Laurence Oberman <loberman@redhat.com>
To: Nilesh Javali <njavali@marvell.com>, mkp@kernel.org
Cc: linux-scsi@vger.kernel.org, GR-FC-Storage-Upstream@marvell.com, 
	emilne@redhat.com, jmeneghi@redhat.com, hare@suse.com
Date: Thu, 03 Dec 2026 08:24:41 -0500
In-Reply-To: <20261203091740.6044-1-njavali@marvell.com>
References: <20261203091740.6044-1-njavali@marvell.com>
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

On Thu, 2026-12-03 at 14:47 +0530, Nilesh Javali wrote:
> Hyper-V DDA forces PCI_INTERRUPT_PIN to 0 and presents every function
> as function 0, so every port selects port 0 NVRAM and the same WWPN.
> A wider PCI config read of the pin is not usable: pci-hyperv clears
> that byte at any access width.
>=20
> Read the port from the passed-through control/status register. On
> 27xx/28xx/29xx bits 15:12 are the physical port 0-3. On 25xx the port
> is bit 15. Replace port_no from ctrl_status only when the INTx pin
> and
> PCI function are both zero; bare metal keeps the value from
> PCI_INTERRUPT_PIN when the pin is valid. Other FWI2 adapters use bit
> 15
> under the same condition and store that value in portnum.
> 27xx/28xx/29xx
> do not use portnum.
>=20
> Cc: stable@vger.kernel.org
> Fixes: 7268e509b43a ("scsi: qla2xxx: Handle INTx not connected while
> passing through")
> Signed-off-by: Nilesh Javali <njavali@marvell.com>
> ---
> =C2=A0drivers/scsi/qla2xxx/qla_fw.h |=C2=A0 5 ++-
> =C2=A0drivers/scsi/qla2xxx/qla_os.c | 72
> +++++++++++++++++++++++++++++++++--
> =C2=A02 files changed, 72 insertions(+), 5 deletions(-)
>=20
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
> index 71fdac896a59..78fe267238d6 100644
> --- a/drivers/scsi/qla2xxx/qla_os.c
> +++ b/drivers/scsi/qla2xxx/qla_os.c
> @@ -2704,6 +2704,66 @@ static struct isp_operations qla29xx_isp_ops =3D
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
> + * 27xx/28xx/29xx use ctrl_status[15:12] for physical port 0-3 when
> the
> + * INTx pin and PCI function are both 0. 25xx uses bit 15 (function
> 0
> + * or 1) under the same condition; bits 14:12 are not a port number
> on
> + * that chip. Other FWI2 adapters use bit 15 under the same
> condition.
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
> +	if (pin || PCI_FUNC(ha->pdev->devfn))
> +		return;
> +
> +	reg =3D &ha->iobase->isp24;
> +	csr =3D rd_reg_dword(&reg->ctrl_status);
> +
> +	if (IS_QLA27XX(ha) || IS_QLA28XX(ha) || IS_QLA29XX(ha)) {
> +		port =3D (csr & CSRX_PORT_MASK) >> CSRX_PORT_SHIFT;
> +		if (port > 3) {
> +			ql_log_pci(ql_log_warn, ha->pdev, 0x00e2,
> +			=C2=A0=C2=A0=C2=A0 "port %u from ctrl_status=3D0x%x is out of
> range.\n",
> +			=C2=A0=C2=A0=C2=A0 port, csr);
> +			return;
> +		}
> +		ha->port_no =3D port;
> +		ql_log_pci(ql_log_info, ha->pdev, 0x00e1,
> +		=C2=A0=C2=A0=C2=A0 "port %u ctrl_status=3D0x%x replaces the INTx
> pin.\n",
> +		=C2=A0=C2=A0=C2=A0 port, csr);
> +		return;
> +	}
> +
> +	ha->port_no =3D (csr & CSRX_FUNCTION) ? 1 : 0;
> +	ha->portnum =3D ha->port_no;
> +	if (IS_QLA25XX(ha))
> +		ql_log_pci(ql_log_info, ha->pdev, 0x00e1,
> +		=C2=A0=C2=A0=C2=A0 "25xx port %u ctrl_status=3D0x%x replaces the INTx
> pin.\n",
> +		=C2=A0=C2=A0=C2=A0 ha->port_no, csr);
> +	else
> +		ql_log_pci(ql_log_info, ha->pdev, 0x00e1,
> +		=C2=A0=C2=A0=C2=A0 "pin and function are 0; ctrl_status=3D0x%x
> port=3D%u.\n",
> +		=C2=A0=C2=A0=C2=A0 csr, ha->port_no);
> +}
> +
> =C2=A0static inline void
> =C2=A0qla2x00_set_isp_flags(struct qla_hw_data *ha)
> =C2=A0{
> @@ -2889,7 +2949,12 @@ qla2x00_set_isp_flags(struct qla_hw_data *ha)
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
> +			 * ctrl_status when pin and function are
> both 0.
> +			 */
> =C2=A0			ha->port_no =3D PCI_FUNC(ha->pdev->devfn);
> =C2=A0		} else if (IS_QLA25XX(ha) || IS_QLA2031(ha) ||
> IS_QLA27XX(ha) ||
> =C2=A0			=C2=A0=C2=A0 IS_QLA28XX(ha) || IS_QLA29XX(ha)) {
> @@ -3256,7 +3321,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const
> struct pci_device_id *id)
> =C2=A0		ha->mr.host_info_resend =3D false;
> =C2=A0		ha->mr.hinfo_resend_timer_tick =3D
> QLAFX00_HINFO_RESEND_INTERVAL;
> =C2=A0	} else if (IS_QLA27XX(ha)) {
> -		ha->portnum =3D PCI_FUNC(ha->pdev->devfn);
> =C2=A0		ha->max_fibre_devices =3D MAX_FIBRE_DEVICES_2400;
> =C2=A0		ha->mbx_count =3D MAILBOX_REGISTER_COUNT;
> =C2=A0		req_length =3D REQUEST_ENTRY_CNT_83XX;
> @@ -3273,7 +3337,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const
> struct pci_device_id *id)
> =C2=A0		ha->nvram_conf_off =3D ~0;
> =C2=A0		ha->nvram_data_off =3D ~0;
> =C2=A0	} else if (IS_QLA28XX(ha)) {
> -		ha->portnum =3D PCI_FUNC(ha->pdev->devfn);
> =C2=A0		ha->max_fibre_devices =3D MAX_FIBRE_DEVICES_2400;
> =C2=A0		ha->mbx_count =3D MAILBOX_REGISTER_COUNT;
> =C2=A0		req_length =3D REQUEST_ENTRY_CNT_83XX;
> @@ -3290,7 +3353,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const
> struct pci_device_id *id)
> =C2=A0		ha->nvram_conf_off =3D ~0;
> =C2=A0		ha->nvram_data_off =3D ~0;
> =C2=A0	} else if (IS_QLA29XX(ha)) {
> -		ha->portnum =3D PCI_FUNC(ha->pdev->devfn);
> =C2=A0		ha->max_fibre_devices =3D MAX_FIBRE_DEVICES_2400;
> =C2=A0		ha->mbx_count =3D MAILBOX_REGISTER_COUNT;
> =C2=A0		req_length =3D REQUEST_ENTRY_CNT_83XX;
> @@ -3327,6 +3389,8 @@ qla2x00_probe_one(struct pci_dev *pdev, const
> struct pci_device_id *id)
> =C2=A0	if (ret)
> =C2=A0		goto iospace_config_failed;
> =C2=A0
> +	qla2x00_port_no_from_csrx(ha);
> +
> =C2=A0	ql_log_pci(ql_log_info, pdev, 0x001d,
> =C2=A0	=C2=A0=C2=A0=C2=A0 "Found an ISP%04X irq %d iobase 0x%p.\n",
> =C2=A0	=C2=A0=C2=A0=C2=A0 pdev->device, pdev->irq, ha->iobase);
>=20
>=20
Hi Nilesh,

Thanks for posting this.

I tested the earlier internal version of this patch, which always took
the port from ctrl_status on 25xx/27xx/28xx/29xx, on an ISP2281
(HPE SN1610Q, fw 9.06.02) on bare metal and with Hyper-V DDA simulated
by forcing the pin and PCI_FUNC() to 0:

  13:00.0  ctrl_status=3D0x2     -> port 0, WWPN 0x51402ec01736925c
  13:00.1  ctrl_status=3D0x1002  -> port 1, WWPN 0x51402ec01736925e

NVRAM was valid and all LUNs were found on both ports. Without the
patch, under the same simulation, both ports got port_no 0 and WWPN
0x51402ec01736925c, and the second port never came up on the fabric.
So the ctrl_status[15:12] decode is confirmed on 28xx.

On the Sashiko comments, I agree with:

- Gating on the pin alone. Bare metal always has a valid pin, and it
  avoids the vfio case where guest .1 keeps a virtual PCI_FUNC() while
  guest .0 reads ctrl_status.
- Excluding ISP8031 from the bit-15 path, since portnum there is the
  physical function used by the shared IDC registers.
- Returning early if ctrl_status reads 0xffffffff.
- New message IDs above 0x0199.

For v2, could you also add a Link: to the original report thread [1],
and Reported-by: Laurence Oberman <loberman@redhat.com>, since this
came out of Red Hat case analysis of the Hyper-V DDA failure?

I will retest v2 the same way, on the ISP2281 and with simulated DDA,
and reply with Tested-by.

[1]
https://lore.kernel.org/all/b6b39c415514de821d8a71cefda41f3d4f53405a.camel@=
redhat.com/T/

Thanks,
Laurence
