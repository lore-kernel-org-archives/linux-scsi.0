Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867929;
	b=EcUqWnmBC5IN7z61ZkxnGJIOTWp/hODmzMjpwx27iErrYxId4p95ZnjQZzqc/B8z9qxz
	 QwXGGBNdbXKvqkzo/C66Bi+TvoNM516Nc/UusMNjhUIjeTGwh3fs//8T1Hk19m6zWMB2b
	 mGZ3TSKwjBc/s+bh4j7NSoGN0Y/PmGxdeq7sFVux/m47edK8PL9RJq9NiCXEeAVscZz+K
	 4n+CFdsY2XDTlFSWqBC0ablNyxRSXZ0ehNWIGKurWRUTd4SXfR8tZSBo2S7ZE7GSg5sko
	 qqTTwe71hjAh5UpoVlRzvMoD28vTHfRAs1MU7qAI/FRXDbAu8brWPompO+6YBoJLMUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867929;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=CNWYatvniUfOsFBwMw33p+/1uel8CCQMSDusF5GZ4aE=;
	b=BJmue3LwLL1ivzrb8P/VY06Nf/NZpS/v31zjXwLg4D1WN9TREdIT71YQC6l3OpNjhFTB
	 4a3YmXTRL7wxTTLF+NAnDDEVQbR8DLTLlWPr/DVZIToOCcv9/6CCqpJ8qg1kYqpdMWckX
	 iQZ2C1XXhkw1zdTk3aCnTjX/cNYtegANdpZ4Aygc4WvsCQyb8YP5XVh9bBXN3aCYKjrDT
	 bhL4gq/rHo/YF6pWWmIEV/8zeO181m6jlJiSFekVnqo3qKtVI3+ZrPdCKGi+CaXQyW8/B
	 XebHceH26MHS4lN2Fq/d68AfEAJxXk6cJh8UMdcRtIjexlFZfBIxWRrZ/QZQNyUQvbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fi6cMs8Z;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EUNj2e0r;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF83606A334
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 15:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF83606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fi6cMs8Z;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EUNj2e0r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797867927;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CNWYatvniUfOsFBwMw33p+/1uel8CCQMSDusF5GZ4aE=;
	b=Fi6cMs8Z5pwQFhJGkWLdocbcheQhwhbmxCuRvEW/uQvJi0uGo6YrK8sVdDrGISvjpxE8Li
	d1hB1JPW1H38bo8ciuHgdGLNlcNbyeNZIIu/vG7wsWKebRxCt8C4RkdCa0mIQ+Es/4R+O4
	RfYY1Smk/5uvvKYY/3FGrWVdApvJAZQ=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-451-yaOnU2kMMqCMvR1yxAj_LA-1; Mon, 21 Dec 2026 15:45:25 +0000
X-MC-Unique: yaOnU2kMMqCMvR1yxAj_LA-1
X-Mimecast-MFC-AGG-ID: yaOnU2kMMqCMvR1yxAj_LA_1797867925
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9248af8b21aso11671516d6.1
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 07:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797867925; x=1798472725; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CNWYatvniUfOsFBwMw33p+/1uel8CCQMSDusF5GZ4aE=;
        b=EUNj2e0rkQrTAl1JO91DMlB8wZtypTZqUaFCYy50IR2fPQt9bQH4La/CO4UMMlfFM7
         a+43m90cXN35XVFRqx9NSw0pmxDw/RK51SuKHyaCmDWrQwYhRemgbENQKkscqacabO5m
         TFVxqujoHtASvZc2vQAxacmplF5nmkrHdvOsCsqUTeGhTs8PR7XS9DqitY7E4n5/AjU4
         Av1TmrwHaOKAHnTjwjPRPFUMsaGpdExBBrNNpF8hloMdZAMcUNcXhhk4dJksHZzoqn+9
         nI64VSkR3JHM+mO5j/bh2rqV0Xt9BRsNWolV3qOdmvDVIJwPb6y/zxyjkGITWvo1muWp
         qR6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867925; x=1798472725;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CNWYatvniUfOsFBwMw33p+/1uel8CCQMSDusF5GZ4aE=;
        b=azk25GGfqxdJYoA9y+qn3u/nAx0sjKTFLKg/q56hC/sWJRaHo7Bh1yQTqIA0vTg7A7
         LwVVUDVXcbBwgqI38swNN8sFEKdWDVMuc/OoHTay6KbJjR4nth6jQaaMe3BHJtPPlKz0
         4JDgFWxpki2ZELMKqxzC1EffKLb/7qr5aOATXxByeK6JL9rtjII/q6k0+rp6w58WgNlE
         L4ubEK+fIF2FQPjjhXes2TvI9m5DZCbvtbUdor1rTy8AZYd9/ZIfEXtb31uTVDn8ODGx
         e3LLjYjGjK/V+WzJK7YhrQQFGWrRye4V4YIKrHNErNqAQRKjF43OQUiSEfvM8+gqdnsK
         1gmw==
X-Forwarded-Encrypted: i=1; AL+hErH1l1q179DGDbrbLl6n5/y5ZoqXBhdoxesmwRumBygtxzOtq0DPATDdttQcHdfBPNjNpjja+xJNwAU8@vger.kernel.org
X-Gm-Message-State: AB4q+uFI8oByIFVegarvEN18VUIJbodFBu5o/vPLUIQbskM/fooPP56j
	39lL6WQKMSa++6/LxxwTYMDcSxewa3+qmrh/zUaIyNhGqYxizPsfi/UvBfKN4kwjC+Bn9idZkFo
	Ozq3i0MpGLrmMGrVzIdvVlzR48BO7nmDCPkha437jNkGCsgOI4m2zApdeR8S0tOocnW8IPi4=
X-Gm-Gg: AZFdTZeNDBOWqVq0NrdA4zlwi7U15JWEQ/5YBCgMwzaatTfxHUkmLneJdy7T7CCoWpm
	1+eTQmuYFmpegQWeFAPx8RZwS4OOkQo1/Oa68eHyZ5L2LbWikzTqauSBVmdJ4GJ1g8Dta8BTKmd
	pfeQ22Q2L+cCukB89jKhwDNR4zouGEaZ0q+Ayo2Z9FCSeeAMk9m7FqTLzCBX3wmLx6WWYy6kPWi
	hktZTR/GWLmBkHns30EZlgYfWwvcj6v2pBSEce07aGuJuDm6cNAgC+sUaOejAzmtgdqojQdTz5p
	cVGHkkcxNuPxs1vIDr7dhTZuiK5daqqYIyv0FBDJHS5ooW8wthJlTAvnYSlHJj2wQiQcF0hPlnv
	1YT0Zl/MYiIh0O6gxbRSr5JmKh17xfSznxzWY1nUU3gS9y0g12CGSbGhy9dvDXoUvQaXLPkfNNY
	3O91F5IXJcTmwaVOxGW0Bw8b6+OYImB8Y+FRlAPYC++Nzm0mBIrUBnBdBY7WRuF70ZUFu+uZmXs
	CHylexbfg==
X-Received: by 2002:a05:6214:5b0d:b0:91e:89d8:a330 with SMTP id 6a1803df08f44-9246eb9de17mr136525996d6.25.1797867924066;
        Mon, 21 Dec 2026 07:45:24 -0800 (PST)
X-Received: by 2002:a05:6214:5b0d:b0:91e:89d8:a330 with SMTP id 6a1803df08f44-9246eb9de17mr136524866d6.25.1797867923258;
        Mon, 21 Dec 2026 07:45:23 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246eb40b69sm56659326d6.0.2026.12.21.07.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:45:22 -0800 (PST)
Message-ID: <ac08f72a3ae5780afcbe1b2d1363b20535ed902d.camel@redhat.com>
Subject: Re: [PATCH] scsi: mpt3sas: Fix use-after-free when dead IOC removal
 races with hotplug
From: Laurence Oberman <loberman@redhat.com>
To: Jia Zhu <zhujia.zj@bytedance.com>, Sathya Prakash	
 <sathya.prakash@broadcom.com>, Sreekanth Reddy
 <sreekanth.reddy@broadcom.com>,  Suganath Prabu Subramani
 <suganath-prabu.subramani@broadcom.com>, Ranjan Kumar
 <ranjan.kumar@broadcom.com>, "James E . J . Bottomley"
 <James.Bottomley@HansenPartnership.com>, "Martin K . Petersen"
 <mkp@kernel.org>
Cc: MPT-FusionLinux.pdl@broadcom.com, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 10:45:21 -0500
In-Reply-To: <f8c05147857a8696b2f3d633e6eb533f48f682cc.camel@redhat.com>
References: <20261221140344.4310-1-zhujia.zj@bytedance.com>
	 <f8c05147857a8696b2f3d633e6eb533f48f682cc.camel@redhat.com>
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

On Mon, 2026-12-21 at 09:59 -0500, Laurence Oberman wrote:
> On Mon, 2026-12-21 at 22:03 +0800, Jia Zhu wrote:
> > When an HBA drops off the PCIe bus, PCIe hotplug removal (pciehp)
> > and
> > the driver's fault watchdog (_base_fault_reset_work()) trigger at
> > the
> > same time:
> >=20
> > =C2=A0 pciehp=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 fault_reset_work / dead_ioc
> > kthread
> > =C2=A0 ------=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 ---------------------------------
> > --
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 _base_fault_reset_wo=
rk()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* doorb=
ell =3D=3D 0xffffffff */
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 kthread_=
run(..., ioc, ...)
> > =C2=A0 pciehp_unconfigure_device()
> > =C2=A0=C2=A0=C2=A0 pci_lock_rescan_remove()
> > =C2=A0=C2=A0=C2=A0 pci_stop_and_remove_bus_device()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 scsih_remove()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* watchdog still active */
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 scsi_host_put()=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mpt3sas_remove_dead_ioc_fu=
nc(ioc)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* ioc freed */=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pdev =3D ioc->=
pdev; /* UAF */
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pci_destroy_dev()=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> > pci_stop_and_remove_bus_device_locked()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* pdev freed */=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* UAF o=
n pdev */
> > =C2=A0=C2=A0=C2=A0 pci_unlock_rescan_remove()
> >=20
> > If mpt3sas is unloaded right after removal, the detached kthread
> > can
> > also still be executing freed module text.
> >=20
> > Pin pci_dev and THIS_MODULE before spawning the removal kthread,
> > pass
> > pdev instead of ioc, and check device_is_registered() under
> > pci_rescan_remove_lock before removing the device. Also stop the
> > fault
> > watchdog at the start of scsih_remove() and scsih_shutdown().
> >=20
> > Fixes: f92363d12359 ("[SCSI] mpt3sas: add new driver supporting
> > 12GB
> > SAS")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
> > ---
> > Testing:
> > Verified in QEMU (CONFIG_KASAN=3Dy, CONFIG_PROVE_LOCKING=3Dy) with an
> > out-of-tree virtual SAS2008 harness injecting doorbell 0xffffffff
> > while
> > racing sysfs PCI removal and rmmod against mpt3sas_dead_ioc:
> > - Unpatched: deterministically triggers KASAN use-after-free in
> > =C2=A0 mpt3sas_remove_dead_ioc_func+0x59/0x70 reading freed ioc->pdev,
> > and
> > =C2=A0 kernel panic (Oops: int3) if rmmod completes before the kthread
> > exits.
> > - Patched: 10/10 concurrent remove + rmmod/insmod cycles pass with
> > zero
> > =C2=A0 KASAN, lockdep, or oops warnings.
> >=20
> > =C2=A0drivers/scsi/mpt3sas/mpt3sas_base.c=C2=A0 | 47 ++++++++++++++++++=
------
> > --
> > --
> > =C2=A0drivers/scsi/mpt3sas/mpt3sas_scsih.c |=C2=A0 3 +-
> > =C2=A02 files changed, 32 insertions(+), 18 deletions(-)
> >=20
> > diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c
> > b/drivers/scsi/mpt3sas/mpt3sas_base.c
> > index b33a3e49608dd..ee4716bd2fa90 100644
> > --- a/drivers/scsi/mpt3sas/mpt3sas_base.c
> > +++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
> > @@ -599,24 +599,21 @@ static void _clone_sg_entries(struct
> > MPT3SAS_ADAPTER *ioc,
> > =C2=A0
> > =C2=A0/**
> > =C2=A0 *=C2=A0 mpt3sas_remove_dead_ioc_func - kthread context to remove=
 dead
> > ioc
> > - * @arg: input argument, used to derive ioc
> > + * @arg: input argument, used to derive pci_dev
> > =C2=A0 *
> > - * Return:
> > - * 0 if controller is removed from pci subsystem.
> > - * -1 for other case.
> > + * Return: 0 on exit.
> > =C2=A0 */
> > =C2=A0static int mpt3sas_remove_dead_ioc_func(void *arg)
> > =C2=A0{
> > -	struct MPT3SAS_ADAPTER *ioc =3D (struct MPT3SAS_ADAPTER
> > *)arg;
> > -	struct pci_dev *pdev;
> > +	struct pci_dev *pdev =3D arg;
> > =C2=A0
> > -	if (!ioc)
> > -		return -1;
> > +	pci_lock_rescan_remove();
> > +	if (device_is_registered(&pdev->dev))
> > +		pci_stop_and_remove_bus_device(pdev);
> > +	pci_unlock_rescan_remove();
> > =C2=A0
> > -	pdev =3D ioc->pdev;
> > -	if (!pdev)
> > -		return -1;
> > -	pci_stop_and_remove_bus_device_locked(pdev);
> > +	pci_dev_put(pdev);
> > +	module_put_and_kthread_exit(0);
> > =C2=A0	return 0;
> > =C2=A0}
> > =C2=A0
> > @@ -703,6 +700,10 @@ _base_fault_reset_work(struct work_struct
> > *work)
> > =C2=A0
> > =C2=A0
> > =C2=A0	spin_lock_irqsave(&ioc->ioc_reset_in_progress_lock,
> > flags);
> > +	if (ioc->remove_host) {
> > +		spin_unlock_irqrestore(&ioc-
> > > ioc_reset_in_progress_lock, flags);
> > +		return;
> > +	}
> > =C2=A0	if ((ioc->shost_recovery && (ioc->ioc_coredump_loop =3D=3D 0))
> > > >=20
> > =C2=A0			ioc->pci_error_recovery)
> > =C2=A0		goto rearm_timer;
> > @@ -710,6 +711,8 @@ _base_fault_reset_work(struct work_struct
> > *work)
> > =C2=A0
> > =C2=A0	doorbell =3D mpt3sas_base_get_iocstate(ioc, 0);
> > =C2=A0	if ((doorbell & MPI2_IOC_STATE_MASK) =3D=3D
> > MPI2_IOC_STATE_MASK)
> > {
> > +		struct pci_dev *pdev;
> > +
> > =C2=A0		ioc_err(ioc, "SAS host is non-operational
> > !!!!\n");
> > =C2=A0
> > =C2=A0		/* It may be possible that EEH recovery can
> > resolve
> > some of
> > @@ -740,15 +743,25 @@ _base_fault_reset_work(struct work_struct
> > *work)
> > =C2=A0		 * take some time to execute.
> > =C2=A0		 */
> > =C2=A0		ioc->remove_host =3D 1;
> > -		/*Remove the Dead Host */
> > -		p =3D kthread_run(mpt3sas_remove_dead_ioc_func, ioc,
> > -		=C2=A0=C2=A0=C2=A0 "%s_dead_ioc_%d", ioc->driver_name, ioc->id);
> > -		if (IS_ERR(p))
> > +		/* Remove the Dead Host */
> > +		pdev =3D pci_dev_get(ioc->pdev);
> > +		if (!pdev)
> > +			return;
> > +		if (!try_module_get(THIS_MODULE)) {
> > +			pci_dev_put(pdev);
> > +			return;
> > +		}
> > +		p =3D kthread_run(mpt3sas_remove_dead_ioc_func,
> > pdev,
> > +				"%s_dead_ioc_%d", ioc-
> > >driver_name,
> > ioc->id);
> > +		if (IS_ERR(p)) {
> > +			module_put(THIS_MODULE);
> > +			pci_dev_put(pdev);
> > =C2=A0			ioc_err(ioc, "%s: Running mpt3sas_dead_ioc
> > thread failed !!!!\n",
> > =C2=A0				__func__);
> > -		else
> > +		} else {
> > =C2=A0			ioc_err(ioc, "%s: Running mpt3sas_dead_ioc
> > thread success !!!!\n",
> > =C2=A0				__func__);
> > +		}
> > =C2=A0		return; /* don't rearm timer */
> > =C2=A0	}
> > =C2=A0
> > diff --git a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> > b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> > index 04255286a2a69..43d0183abe68c 100644
> > --- a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> > +++ b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> > @@ -12559,6 +12559,7 @@ static void scsih_remove(struct pci_dev
> > *pdev)
> > =C2=A0		return;
> > =C2=A0
> > =C2=A0	ioc->remove_host =3D 1;
> > +	mpt3sas_base_stop_watchdog(ioc);
> > =C2=A0
> > =C2=A0	if (!pci_device_is_present(pdev)) {
> > =C2=A0		mpt3sas_base_pause_mq_polling(ioc);
> > @@ -12659,6 +12660,7 @@ scsih_shutdown(struct pci_dev *pdev)
> > =C2=A0		return;
> > =C2=A0
> > =C2=A0	ioc->remove_host =3D 1;
> > +	mpt3sas_base_stop_watchdog(ioc);
> > =C2=A0
> > =C2=A0	if (!pci_device_is_present(pdev)) {
> > =C2=A0		mpt3sas_base_pause_mq_polling(ioc);
> > @@ -12684,7 +12686,6 @@ scsih_shutdown(struct pci_dev *pdev)
> > =C2=A0	_scsih_ir_shutdown(ioc);
> > =C2=A0	_scsih_nvme_shutdown(ioc);
> > =C2=A0	mpt3sas_base_mask_interrupts(ioc);
> > -	mpt3sas_base_stop_watchdog(ioc);
> > =C2=A0	ioc->shost_recovery =3D 1;
> > =C2=A0	mpt3sas_base_make_ioc_ready(ioc, SOFT_RESET);
> > =C2=A0	ioc->shost_recovery =3D 0;
>=20
>=20
> Hi Jia,
>=20
> I was sceptical of this one at first, but I can reproduce it on real
> hardware, without QEMU or doorbell injection.
>=20
> 7.4.0-rc5+ with KASAN, SAS3224 HBA, one disk with write cache
> enabled.
> I set Link Disable on the root port, then removed the HBA via sysfs:
>=20
> =C2=A0 BUG: KASAN: slab-use-after-free in pci_stop_bus_device+0x126/0x140
> =C2=A0 Read of size 8 by task mpt3sas_dead_io/948392
> =C2=A0=C2=A0 pci_stop_and_remove_bus_device_locked+0x4a/0x80
> =C2=A0=C2=A0 mpt3sas_remove_dead_ioc_func+0x3d/0x60 [mpt3sas]
> =C2=A0 Freed by task 948197:
> =C2=A0=C2=A0 pci_stop_and_remove_bus_device_locked+0x52/0x80
> =C2=A0=C2=A0 remove_store+0xcd/0xe0
>=20
> The window is not small. scsih_remove() sat in sd_sync_cache() for
> about
> 3 minutes with pci_rescan_remove_lock held, while the dead_ioc
> kthread
> waited on that lock with no reference on pdev.
>=20
> So I agree with the pci_dev and module references, and with passing
> pdev to the kthread. I don't think the watchdog and remove_host
> changes
> are needed. mpt3sas_base_detach() already stops the watchdog and
> waits
> for the work before ioc is freed. Stopping it early means a removal
> during a firmware coredump can leave shost_recovery set, and
> SYNCHRONIZE CACHE then gets HOST_BUSY indefinitely. Dropping the
> later
> stop in scsih_shutdown() also lets _scsih_complete_devices_scanning()
> restart the watchdog.
>=20
> Could you send a v2 without those parts? I will test it here.
>=20
> Thanks
> Laurence
Hi Jia,

Following up on my earlier mail. I tested your patch with only the
pci_dev and module references, passing pdev to the kthread, and the
device_is_registered() check. The watchdog and remove_host changes were
left out. The diff I used is below.

Same hardware and same test: SAS3224, one disk with write cache
enabled,
Link Disable on the root port, then sysfs remove, with KASAN enabled.

Blocked task traces show the same race. The dead_ioc kthread was
waiting
on pci_rescan_remove_lock while scsih_remove() was stuck in
sd_sync_cache() for about 3 minutes. With the references held, there
was
no KASAN report, the kthread exited cleanly and the module use count
went back to 0.

The original failure was on 7.4.0-rc5+ and this run was on 7.4.0-rc1+.

If you send that as v2, you can add:

Tested-by: Laurence Oberman <loberman@redhat.com>

Thanks
Laurence
