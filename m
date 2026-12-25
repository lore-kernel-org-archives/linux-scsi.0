Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798219265;
	b=t3k/BZpYBYWQzqMNjUBv5yktX1XtPtlsyljWBOnm6XNLAl6vpdp6bMmpXj8o9KXryvLf
	 zrZfD2wwTCpuhJWXy4ceEBBMR4+yFH+YXx5PecywfOS57HnXTKJQ00Wjdd62/IW3EIhPg
	 7GLMY+iEEKZaGuTKcDQAUFD7VuQnrYahsS84+0DSb+7nw0crDgtKOIhECz+cVv5A8p4uQ
	 GdVUaH0KqD+aUlrf/RVc2OYYjcFPdnsWJx3t4r3yv7NIK7MzBs6b0K5o/X3sXlUjELO7I
	 U3T+N3NzWhx3v8s9aNNPbiuc3sLruUwDeJPDz/OLiKG0fnD5yBuaU2pLyhPr2GyQAyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ljVUJdNMKghPjG0Qivf3xt0wqfx8K5S4ttSWPJ/yh0M=;
	b=NRPGvevQbZF3h65oTPSB0+hz67WfYmxjiXLLjCZHfL7YaHFIscLcdG+D+Uf1p1Uvcv2X
	 KNkec3e0Svn9A+IL7v1xB5s5ntESDif35VmTRpaFw25zpqmPlwhAV8mPB6LMqyKAv6X/h
	 FaJbB/NdZp/5wEtPjTPRjKQdF6Xc7qKCrf19i2HVGtQLp/4I9ojt7744ks0NqMRQ1Xnb3
	 lFLHPApOwk5E2BGTlMFYlHhcJwDwWUsIfOqGeIcyt7bAvKXinO2TuPu1VQ5CjJKofm889
	 pJoLeSOsubMmkl8GqvEB/OQYUw6qO1sBnpeStlq+kQ8RnrGTTOZHMEKYDNBvlHtHvyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7JH5g9H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8AF606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 17:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7JH5g9H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E66831F000D9;
	Fri, 25 Dec 2026 17:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798219265;
	bh=ljVUJdNMKghPjG0Qivf3xt0wqfx8K5S4ttSWPJ/yh0M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N7JH5g9HBlINfNxSmkCdd7CDGF2OgSkB09tIYqAH87qdzxA4WsIKipqrIAPwv8Ykx
	 CVrV2VIWvg7jBJqNrWqZsfAkC0jGElZjItblPXZwVQS8QrYUrDWABoqCb3nsa0v+Av
	 qylwBfCdZ4fPwidaBVsIVwxtfNBTKgaa5KFn9qhVqtvlWz5cdl536H45CKBPhRDJ3f
	 QNAI5ugnAbKHtVATfEds0QGzy4F1Gdb+Jn5GiZnWrRhuJ02AFedexJvyDRhrAGyI3w
	 be410IHzVgtpDEofEQNk41JL4f72Hm0OpGuBIOovxnAdzbaKyoddd/FxkevorHWOmU
	 evayBij8QoKPA==
Message-ID: <sashiko-outbox-288366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: leapraid: disable the device if requesting
 regions fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hezekiah Mogere Joseph Mayaka" <hmjm081106@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261225171036.1132541-1-hmjm081106@gmail.com>
References: <20261225171036.1132541-1-hmjm081106@gmail.com>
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
Date: Fri, 25 Dec 2026 17:21:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: leapraid: double pci_disable_device() and bogus region
  release on error
--

commit 36b2bfe212ed51886a4c50ff3355acfb95e18dc3
Author: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>

scsi: leapraid: disable the device if requesting regions fails

This commit adds a pci_disable_device() call in leapraid_enable_pcie() when
pci_request_regions() fails.

> diff --git a/drivers/scsi/leapraid/leapraid_func.c b/drivers/scsi/leaprai=
d/leapraid_func.c
> index 573bccf1a4cea..b2c70d6c0b45c 100644
> --- a/drivers/scsi/leapraid/leapraid_func.c
> +++ b/drivers/scsi/leapraid/leapraid_func.c
> @@ -6946,6 +6946,7 @@ static int leapraid_enable_pcie(struct leapraid_ada=
pter *adapter)
>  	if (rc) {
>  		dev_err(&adapter->pdev->dev,
>  			"Failed to obtain PCI resources\n");
> +		pci_disable_device(adapter->pdev);
>  		return rc;
>  	}

[Severity: Medium]
Can this still call pci_release_regions() on unacquired regions and disable
adapter->pdev twice when the device was already enabled?

pci_enable_device() is reference-counted via pdev->enable_cnt.  If the devi=
ce
was already enabled before leapraid_enable_pcie() ran (for example, via sys=
fs
enable_store() before driver bind), this pci_disable_device() only drops
enable_cnt back to a non-zero value.

leapraid_set_pcie_and_notification() still jumps to out_fail and calls
leapraid_disable_pcie(), which gates cleanup on pci_is_enabled().  With
enable_cnt still non-zero, it releases regions leapraid never requested and
calls pci_disable_device() a second time, unbalancing the enable count.

Having leapraid_enable_pcie() roll back all of its own acquisitions on every
error path (including dma_set_mask_and_coherent() and ioremap() failures) a=
nd
returning rc directly from leapraid_set_pcie_and_notification() on failure
would avoid relying on pci_is_enabled().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225171036.1132=
541-1-hmjm081106@gmail.com?part=3D1
