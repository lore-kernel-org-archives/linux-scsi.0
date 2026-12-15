Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304841;
	b=05DIe6VTATFPjA/AA5VXlhTYg3f3A65u7Y4vTLmw7L1FVzez8KnMh0cT3LkHV5mxm+8v
	 o9Z7qLXLCq6YoHC+VLjCg/69A5ELrhD+JdbacjLvYhpQnddEVzyWw34NatdRhra2qIM+A
	 sm6qOJ/z2oJKsPHBZfMtMblxesyrYpOFxYBBmH1hW1TuYofb/Dol2LW1dNsu49+GWxBM7
	 I8NoAuqTxObgwXr+nZnbFaqN26DlMznJGVolQ6JAUDXI1ClbPcYEGAyNIVBl19OTt5jsb
	 GvrBSKzqgLI8q7Gn+4GWudlWhA65vVXaiirxxGd+xXNr4y39EqhEtC4daLqvidvZGvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304841;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=ogn8kyM5lmAY6EUgONunVPy+VJ02BBcRIOcrIsGRVx4=;
	b=bxBH1msNfCssPpdcn/c0s6tfQoLqRUKCK9t/pM8n3y+l2A6S1W/vuvwx2tNu8+PwtsHJ
	 7UZW7rdEpv6YgcmJrk9TeNKofVqY+porp1Q7Rns/0EXVvXWidVrph2YHRTq9GcRm+FaES
	 E/vY+6S6fQX5elEgTzBY+6hTCNj1DuK/ubu/upc0t60/rK473EUDvKnO3S77kXUolWVWi
	 BBxTHDwMHadcH1iWuPNbzxq8aHiX6LD7c2qei9vIoey5+oVfGNPBJ9p0ImFifrtS6QGV/
	 tNyf7GQOJb3/RHxi2L8nXvgWHI2roMOg/TxVrKrGXCOZKGkPoVfVm+0koBM4O6uV2rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgUGc8C6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CF0606A31D;
	Tue, 15 Dec 2026 03:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgUGc8C6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47E601F00936;
	Tue, 15 Dec 2026 03:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304840;
	bh=ogn8kyM5lmAY6EUgONunVPy+VJ02BBcRIOcrIsGRVx4=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=PgUGc8C6eVqWeuGy3vM8+VfB+awR9vyKljHGRIofFUGNfmb/WqbTKceIlAnyqTBDP
	 YEciUxT3o7RysHEe51gSfmEvee4NjXduvt8yCjJTg0XsZ3bwkcv5yNkVLJkxqU5tYV
	 NxRghXEoVaieX/nZjuza6Nsxuu5Hhs+sm1IKVX2p7xLKbNLVN3GFWKavo/2DkOE45y
	 ukS05xeJO1woCEoG+7cguzoz2lF3XIZEm80I/1f1NBmRDTjYLI78PeDjdisIYH1gGH
	 5lIW5RM6dbOwepSZRzxZ+8MMErRC5ryRMhBdONAHTJ2Uxyd/SbyxQNFaPQtqJF6HHn
	 Jk4j5YTZ+BqYw==
To: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
Cc: Pedro Sousa <pedrom.sousa@synopsys.com>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
  Ajay Neeli <ajay.neeli@amd.com>,  Alim Akhtar <alim.akhtar@samsung.com>,
  Peter Griffin <peter.griffin@linaro.org>,  Krzysztof Kozlowski
 <krzk@kernel.org>,  Minda Chen <minda.chen@starfivetech.com>,
  linux-kernel@vger.kernel.org,  kernel-janitors@vger.kernel.org,
  linux-scsi@vger.kernel.org,  linux-samsung-soc@vger.kernel.org,
  linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] scsi: ufs: Constify struct ufs_hba_variant_ops
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <490c9f6e5b3838237265d476dbdfe65bf4fdf0d3.1797004524.git.christophe.jaillet@wanadoo.fr>
Message-ID: <yq15wwv6xhg.fsf@mail.kernel.org>
References: <490c9f6e5b3838237265d476dbdfe65bf4fdf0d3.1797004524.git.christophe.jaillet@wanadoo.fr>
Date: Mon, 14 Dec 2026 22:20:38 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Christophe,

> 'struct ufs_hba_variant_ops' is not modified in these drivers.
>
> Constifying these structures moves some data to a read-only section,
> so increases overall security, especially when the structure holds
> some function pointers.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
