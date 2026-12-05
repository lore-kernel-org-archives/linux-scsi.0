Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453026;
	b=njOkKdjjueYDD02OhSV09FRfEbzl/KIz+Aq1wCHFKc2Ehsg3XVvuCRXOERpP7WFNNwSK
	 uTi/zjaKhEf97/p7msElYsTKuf2Z/i2h/cYFUGPbhCsHuGA8sN5xXpa+vAS1K+0SGD3of
	 /AtsyQ2zsLbCrPAzL/aiLQCuLGuotn+UJ5VAZ/R8L9oOo1j0Xt4BZo9shE9dprC7BPrFw
	 7taKGaeQWFBAKq9inaeYsryOVrli8R8hBpYa4OduuY1MvvLru+U9sVRYgb2uJYyenuelg
	 tfgITPwcACPCNhOuqRZwirl0nQk0zKD4o44JkG8g6JwkPO1QIXCGE4eVSOPQOaunzrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453026;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jd3NFVPwT77wFuMdXIcGJicEU+MBdxNVkZkyUC9bv+E=;
	b=5G4pySYXNDNdj4obDN7lZsRGs7BGcpAPZdW6vepkNAIedtBErNdPfw2jJRnIDciagv5P
	 Gu9Az8jtAFLj0iL+s6YEHkD2SVmiGOV5FFY416XXYHbJR0p2Vo7xCDxDvke+UFsCxLV75
	 YfNnf1HYj7qKCSqkcGPsBLTQ3smI/tZbhKW3p7K9o8vmpNLK8B7Gz0mwKdWLU8ifOlvvX
	 oZ4LzbxEABo5guuGEzAzyrmpZFakebIslyTeY2CIY40alumBvQlGdwjlBoqjYdF54B4vi
	 vMkSIaaIf0recPnyrJcdMdEYw4a+pkcDeY8TUtpfR2ugjD1RWM/J2KQfRetj9Bx3aHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRMb4ZyZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94983606A322
	for <linux-scsi@vger.kernel.org>; Sat,  5 Dec 2026 06:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRMb4ZyZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E9151F0092B;
	Sat,  5 Dec 2026 06:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796453026;
	bh=jd3NFVPwT77wFuMdXIcGJicEU+MBdxNVkZkyUC9bv+E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hRMb4ZyZE8PebfhDJpGeSzCj8BV4gE6Xn2b+mcbxPTCu1MzrHBz18GCK2dBZk+PsX
	 TtApVEbojoXoU9bkmbUpiCKrSgwMUQsgrVVqo0vzdPz7vYJpYZLHFeLsBF069Vr9LS
	 IXicqmTe3Kv7I5Z1e7Tc28PnTDO7+Ij4ccFKbxR2DYkJLJRZrJW5v8a77NOJ6DXrlY
	 iBi+MclA5ICcgCcMeqZXCk7Ea2DgCUmwthd6K3+jut4JnjR1sknJdnA+ifwEYk5oBX
	 r896TK8845NuecDJO+UJ9p+54aCO+0pD3kKYeY37uujrPOA7+P3KrtlK3tIt6cL0xC
	 Dtj8jbhNWyonw==
Message-ID: <sashiko-outbox-251140@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/9] scsi: pmcraid: Take host_lock around
 scsi_report_bus_reset()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Praneeth Balasubramanian" <praneethb2002@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261205063229.2518424-4-praneethb2002@gmail.com>
References: <20261205063229.2518424-1-praneethb2002@gmail.com>
 <20261205063229.2518424-4-praneethb2002@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 06:43:45 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: pmcraid: inaccurate commit message on
  scsi_report_bus_reset() callers
--

commit e41b1e7540626168be8906f8531fd59939eac186
Author: Praneeth Balasubramanian <praneethb2002@gmail.com>

scsi: pmcraid: Take host_lock around scsi_report_bus_reset()

This commit adds spin_lock_irqsave()/spin_unlock_irqrestore() on host_lock
around scsi_report_bus_reset() in pmcraid_handle_error_log() and
pmcraid_error_handler().

> Add spin_lock_irqsave()/spin_unlock_irqrestore() around
> scsi_report_bus_reset() in both pmcraid_handle_error_log() and
> pmcraid_error_handler(). The other callers of scsi_report_bus_reset()
> in this driver already hold host_lock and are unchanged.

[Severity: Low]
Are there any other callers of scsi_report_bus_reset() in this driver?

pmcraid_handle_error_log() and pmcraid_error_handler() appear to be the only
two call sites in drivers/scsi/pmcraid.c; the only other mention is a comme=
nt
in pmcraid_ioa_reset().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205063229.2518=
424-1-praneethb2002@gmail.com?part=3D3
