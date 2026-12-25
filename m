Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185172;
	b=wmae7Ho/MccSKGtCvlHnx0K5HYZkI2RrnzEVYn+Tf9gs2cDwhbZXy/tWw4BVm1J4QuWT
	 jXZ4rb2ZSLzgadZOzgXemh48pNNPqMwWqY3ct3mwd0PkIV+QF4RrqN4PQtt9dpfRlibK1
	 LQAmKemhLP+5cTX+RwFgHVRZ9mEKe04BBd4FL3kosfiWYUCZAB1uuf6y5S7jbdEsu2cmQ
	 xdtZQRcM0oSH8L2nRi3UnryewwGOBP5WaxtafZySbjMkvoEEusdnSLKdFtZnjEc+nxyMX
	 BtdhcCZI/pVPhR0scx9AyZ2MQcX2dCF/Kzf2UC/1cPoG3fpBB0fSa6MMPNLfhswjYBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yCIbNAPR+5OBpWOCsjWIt0X6v1KXeiE2rV7xQw7R8Ug=;
	b=eveCrBXjn59LwnEqY5ABFRjMW3JZ8wG8/t/L9GSkJ/QPyCNBpc/Q+hGWWRu4Dr8vrX9T
	 kRUg+Zg4HZp1/2RTjWxpoEhGEEIQTsIvhicc9VkAahdCXSW5aXLtqQYVEh8tpU9XRB/9V
	 UQOUnBzr7DXgdFggY0g8nt63l4YhoMA4/wz0p/b+8FR/KKCLJj6ZVHHkG/4jeMSwU7XQT
	 opBXBdOzauLc8cvqI/FdaICjtBG/Dye+g8kbw2/+ul88wy2iO11Ys/ryL0xwPC1Up2F+e
	 Xxk8/6l0vUkR/eEc2ZucwPJ3c1MVn1nwWswdW+yUT7hfnFhZ06+ATxaPVNwkKoD1euw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R82d3rHn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CF0606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 07:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R82d3rHn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C0E21F000D9;
	Fri, 25 Dec 2026 07:52:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798185172;
	bh=yCIbNAPR+5OBpWOCsjWIt0X6v1KXeiE2rV7xQw7R8Ug=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R82d3rHnUD03RN8P2Sz1mW+0GMkGPFjZZEqH6q2OWf5AJFUmjbzuCu/Tp5f6vtoJn
	 3rTp+BzV83ohXYzTxpRw4vuU0yr+snq5fr+tTXNZG3BUJv9UC/5RYzDG4QwuDH4lq5
	 BBgSwTvFZ3hHCwGKFz8cGBQO4HnSjYRfMIcBjj8WjfcmrsS/MMhk1htOlbw7pU0yOW
	 uW8mzawPCoh/TN7tmXJftJT/oIRvXxioibLWVIlsw8BIcomC1Y3VpCq6X+nUNb7c8s
	 GzKgO+/LLp7u/pUG6xB6FFnFlLIIupy+cPOXN1J8irGuP/EF1tmKTIQ0pUO4VAm19X
	 pT0kWa1Q7odpA==
Message-ID: <sashiko-outbox-288014@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: ips: Disable interrupts in ips_eh_abort()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ginger Li" <ginger.jzllee@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261225074627.35258-1-ginger.jzllee@gmail.com>
References: <20261225074627.35258-1-ginger.jzllee@gmail.com>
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
Date: Fri, 25 Dec 2026 07:52:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: ips: inaccurate Fixes tag cites e83b47309f73 instead of
  8fa728a26886
--

commit f6d18655b14461cc7da937c05897557aba7bedf7
Author: Ginger Li <ginger.jzllee@gmail.com>

> scsi: ips: Disable interrupts in ips_eh_abort()
>
> do_ipsintr() takes host_lock in hard-IRQ context, while ips_eh_abort(),
> which runs in the SCSI error-handler thread in process context, takes it
> with interrupts enabled. If the adapter interrupts the CPU running the
> abort, do_ipsintr() spins on host_lock forever.
>
> Take host_lock with spin_lock_irqsave() and release it with
> spin_unlock_irqrestore() in ips_eh_abort().
>
> This potential bug was found by an experimental static analyzer
> for concurrency bugs.
>
> Fixes: e83b47309f73 ("scsi: core: Drop Scsi_Host.default_lock")
> Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>

[Severity: Low]
Should the Fixes tag point to 8fa728a26886 ("[SCSI] allow sleeping in
->eh_abort_handler()") instead of e83b47309f73 ("scsi: core: Drop
Scsi_Host.default_lock")?

Commit e83b47309f73 ("scsi: core: Drop Scsi_Host.default_lock") only
converted host_lock from a pointer to an embedded spinlock_t.  Commit
8fa728a26886 ("[SCSI] allow sleeping in ->eh_abort_handler()") removed
spin_lock_irqsave() from the midlayer and added spin_lock() here.

Citing the later refactoring prevents automated stable-tree backports to
older kernels.  Consider updating the trailer to:

  Fixes: 8fa728a26886 ("[SCSI] allow sleeping in ->eh_abort_handler()")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225074627.3525=
8-1-ginger.jzllee@gmail.com?part=3D1
