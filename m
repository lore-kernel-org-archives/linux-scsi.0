Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586064;
	b=rsrgNLRyYbZJ5ZvSZQKNtW64/ivQaG/GFLyi6efAx+PT7dyxQN1SiyAiGlJAsM49AmqB
	 VqOQQjEWFPGaftBGi/Fo2ghv7rnwtqCx8/E2ktIGlAerKf1yEagak7UP5pmjrQQs4x56y
	 xJACUjphHxBatMb14dHgCExEZj3g/GWItC4vAPu2Cz6nXTUtXx6qcXpOsds2h7djfCuwS
	 cOmNFgNk11YfOqpAPo6t3PTP5HWcM2Q+F8XNiactcSA0l8RI8YWq1AVwet9NUDRUlEpnU
	 km+SLT/wV5cHJFj9Lp1YD7bl1I6Rbi8hlIq2F7YzW51qvvLnW+haph9xr+Rdh4Jv1jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4AdODIvjPrQzlSLZIkbA6c/nWTSjDbclt1dNPmS5IbY=;
	b=nEYTUpfwEK1tLLKI/W0rDpeNVdTgm2KTKcbsVL8kHB9nTrIajwghOHiWgVy0dtw45JPS
	 j8aDnHMZd2EeaPWh4M8WKl+yuWtk/hoLHBYitNOMjvQWTZ0Jqw2SC+rw45qRNsmM6UYsd
	 FS0MhJtQloftKrKMds21OUqGnN2FwNYlHf93YGuZwlbKB0rAX/EhxYwg2cL+tWON/H7ff
	 QTn3G0SeqRLGvCpGePPhm58o+yLNhZHWQ4N+yYYHMRWjbRFjSg2zoRc43d+rvpGKYiqGR
	 d8dH8IbnuG8k707N68f8ciCJY2Tx6oEQPYFZc2cLcF30iBfjFnGTC5ud6aNF1h9zbkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGfkDgLc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0928E606A32D;
	Fri, 18 Dec 2026 09:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGfkDgLc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7251F000D9;
	Fri, 18 Dec 2026 09:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586063;
	bh=4AdODIvjPrQzlSLZIkbA6c/nWTSjDbclt1dNPmS5IbY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QGfkDgLcxGgGQ0xcl4gI5yNA6Y5xtDLJ8BD/ZcoGfiqa1jLEtpxQDvmh2b7u8oAzp
	 N3Zs3EE+3+pDxQz/EF3DJjB1dJS2hxd+roHUf0Px/JFLFQIk8bjV0wFmWG9SluNHxN
	 IdQYqtdCoc5RKcS/LIVDae3lgRu0ERqwcL2H6Y/aQgmmTgZLSWZBay1DAJyFO+AYd1
	 Mrh37ELmlXo5PD8iZpJ+n200YIk8JzLsAtFbroiW3t/AABbon8DUr17O5ULEY9JmCG
	 z5FOWj/coaDGmidneF1/lKepHh1TubgJBztcnvD/z5lRgc4k9PA22nxPH+EoyVvwDj
	 ZwLJLLqQZ/7Cg==
Message-ID: <sashiko-outbox-277174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/7] accel/qaic: Skip MHI restart on PCI state
 restoration failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Cheng" <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com, vishal.l.verma@intel.com, djbw@kernel.org, karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com, ogabbay@kernel.org, yangxingui@huawei.com, James.Bottomley@HansenPartnership.com, mkp@kernel.org, jeff.hugo@oss.qualcomm.com
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org, linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-crypto@vger.kernel.org, qat-linux@intel.com, dmaengine@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org, kvm@vger.kernel.org, virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org, newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com, vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261217091617.24097-8-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-8-icheng@nvidia.com>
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
Date: Fri, 18 Dec 2026 09:27:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/qaic: early return in qaic_pm_resume() unbalances
  pcim_enable_device()
--

commit a91b31748a238c50b63a8b76b0701c6c8ba9693d
Author: Richard Cheng <icheng@nvidia.com>

accel/qaic: Skip MHI restart on PCI state restoration failure

This commit skips restarting MHI in qaic_pci_reset_done() when PCI state
restoration fails, and returns early from qaic_pm_resume() if
pci_restore_state() fails.

> diff --git a/drivers/accel/qaic/qaic_drv.c b/drivers/accel/qaic/qaic_drv.c
> index 52ac1b906171c..383f2b1d2eb31 100644
> --- a/drivers/accel/qaic/qaic_drv.c
> +++ b/drivers/accel/qaic/qaic_drv.c

[ ... ]

> @@ -754,18 +755,20 @@ static int qaic_pm_suspend(struct device *dev)
>  static int qaic_pm_resume(struct device *dev)
>  {
>  	struct qaic_device *qdev =3D pci_get_drvdata(to_pci_dev(dev));
> -	int ret, restore_status;
> +	int ret;
> =20
>  	dev_dbg(dev, "Resuming..\n");
>  	pci_set_power_state(qdev->pdev, PCI_D0);
> -	restore_status =3D pci_restore_state(qdev->pdev);
> +	ret =3D pci_restore_state(qdev->pdev);
> +	if (ret)
> +		return ret;
>  	ret =3D pci_enable_device(qdev->pdev);

[Severity: Medium]
Does this early return leave pdev->enable_cnt unbalanced?

init_pci() enables the device with pcim_enable_device() without pinning it,
and qaic_pm_suspend() calls pci_disable_device(), dropping pdev->enable_cnt
to 0.  Returning early here skips pci_enable_device() while the driver stays
bound.

When the device is later unbound or removed, devres runs
pcim_disable_device(), which calls pci_disable_device() unconditionally,
triggering the "disabling already-disabled device" warning and underflowing
enable_cnt to -1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217091617.2409=
7-1-icheng@nvidia.com?part=3D7
