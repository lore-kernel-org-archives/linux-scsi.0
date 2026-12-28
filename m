Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426621;
	b=h3Ti9zVoSIj+f9XaoS3PInzB8RbG4rTdNRqYSJ5xN00JylEZ5lELoeybHF1+uYEmMWDP
	 9ukZgtdbYtaaYbwti/erogxo+ybDH9zcuiSe8RkWutHCLjN7KdSC2vXbLg2pKhLVPpXq9
	 W69O+7Z/lyEfaMFx536wh+THq18+Y4jtcDtjwhi0Edj+I2x203CFLPCniu3+IFXAs4+Mi
	 EGYmbKiWhS6dV5zlIPgxL64YIDa7/UQDLyzl1/3BlcwoGGrfmJDa4Sktl4xw5bXj9EFbO
	 mkBfZVGmRIP6VJUfAB879aMuaMveWV+mlLaQGilzP2pK3WwVL5UCli5HfBX51OADfgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2o3e4X8wK6eDwF0QNVax34RrXhSDQ5cwNj45a90SYY0=;
	b=Oc0fECACV86lNsOEX/LTkTGB24+AQoPgNR3Gn9LSMjgau0xhiTmnPEZgfQ7NPcyNkhbv
	 clcid7rjHDbzJ08rrRbg4xqd9qwRAGjG9MlFzEggtirTBNcZNfvsq0G+hkmjdyAw8e0x0
	 I66vxh0slzJRlHTqZfuYhOAzNuSKD9H9mxH8Ll/r25/SFVd8lTijSeh/Wv2tYEtlQH5MN
	 tXRgeZ+ElvoRuNYrNZVve+Eim7+ktPO45CWupR0jOzSQ6B9VNSgfWR8dD5hRmw04Pg8/K
	 18ls+iQ6gWQT+w/+YTSBdwKVPFJMHUc22GlSiychv49neuQML2ieDtt18tw4VCl+Ycw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miOn4vY9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2DE606A68F;
	Mon, 28 Dec 2026 02:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miOn4vY9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AC791F000DD;
	Mon, 28 Dec 2026 02:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426620;
	bh=2o3e4X8wK6eDwF0QNVax34RrXhSDQ5cwNj45a90SYY0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=miOn4vY9PBn1knhBkIKTQ9XIlneOpJqtb8YKPQxhtri2O9Oxn0ySJ9VKVMKfzR/gn
	 ZmOyzOuycYlvxPDhunynO5pvI8q+rviYpYU4Qq2DunDuveFqAY4wtxwVOEpjJgLgJS
	 1K+pvz+nVC33xkSGK/rKWwiysOBYNIH+WSb7kES4gWCaTpjPqjCBuJNZBaHynPxAa7
	 bQdcPb4/5yhy4oeDZ1WDAoFcaHN131UvyOwIeI7p+T3RBcwcbZDJX26fRsqH3B0Z7U
	 bhAf71jdn9JRH/QZkJMQfgLk0BtL8WN5bp6smJhW3BNbOhDJVgth/VrfCb28JGB2wn
	 HGtkij5PXV5uw==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Pedro Sousa <pedrom.sousa@synopsys.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
	Ajay Neeli <ajay.neeli@amd.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Minda Chen <minda.chen@starfivetech.com>,
	Christophe JAILLET <christophe.jaillet@wanadoo.fr>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-kernel@vger.kernel.org,
	kernel-janitors@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] scsi: ufs: Constify struct ufs_hba_variant_ops
Date: Sun, 27 Dec 2026 21:56:37 -0500
Message-ID: <179788642748.1776527.2871103635344619056.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <490c9f6e5b3838237265d476dbdfe65bf4fdf0d3.1797004524.git.christophe.jaillet@wanadoo.fr>
References: <490c9f6e5b3838237265d476dbdfe65bf4fdf0d3.1797004524.git.christophe.jaillet@wanadoo.fr>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Fri, 11 Dec 2026 16:55:55 +0100, Christophe JAILLET wrote:

> 'struct ufs_hba_variant_ops' is not modified in these drivers.
> 
> Constifying these structures moves some data to a read-only section, so
> increases overall security, especially when the structure holds some
> function pointers.
> 
> On a x86_64, with allmodconfig, as an example:
> Before:
> ======
>    text	   data	    bss	    dec	    hex	filename
>   19751	   6896	      0	  26647	   6817	drivers/ufs/host/ufshcd-pci.o
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: ufs: Constify struct ufs_hba_variant_ops
      https://git.kernel.org/mkp/scsi/c/814e5a8192fa

-- 
Martin K. Petersen
