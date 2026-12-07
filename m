Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670859;
	b=iT+F1Rat3f37EYKcxrkwWKTiAkDKWEDGrmjPfp7mL3iHoKNrk20k7RDYnyNIUmIqIQS7
	 Hi1zgN6IdRKaTXGpx12Tgevd2DX0Co6Agxh5T5veN7ZHfXVtNJ0BtUwm7wyvbn7yMp4D6
	 inh9dCae4jDFJ0YAS76XueObnEUS75FFUc+By82uEmcfSZtofxDr4ruD5Ky0ddxFwnXUF
	 40fvnuM/z01KZmoteBQ2tp7Ebz++7Bs4YFB9PVmlOFAZ+F6qGaQ+nza6bs1GZFYmtl0A+
	 Kpwa5fzqKyC+UU+4rH5YmHZWH8YS/A/BEzB7MOKMXghGC4wgj2nwTXx+cjq7UG5+1cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670859;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wQPXb/yemION9xUEbSQQ28G/D0FoT/4t1NthmTuwarY=;
	b=HD+D/bWVUCr1VQxWGNab5Q6sqr13m9gGY78YIUzl7iSFUyazIaya6fWBVlYa67pck+W6
	 y/1ZGNg8BNfXlBYNugG1zX7U7BVWB1dXYVMPCm1aUiwOd5UuZ92Ef6ot3c/cskDrW9G2F
	 8kzxlHQZGzl7a8WHh4MA6sw/yFrioyW9PbxHcHZEcoVijwk/WvfIEHWDIB4P+kGFYt3Qn
	 NeQhOF95DCh/ECOo8R1jiNpszKp6IbzhOWjnqzoqYTTRnCFmguFxPKnKenpG8CFezUJb4
	 T0YQEQ3VeM39/NCdBQb1z/3lbAX12qwzA0u/cdvQoWqCUKGzrTOjis7VecsybQTclzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TP20egEt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A194A606A31D;
	Mon,  7 Dec 2026 19:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TP20egEt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009701F0093B;
	Mon,  7 Dec 2026 19:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670859;
	bh=wQPXb/yemION9xUEbSQQ28G/D0FoT/4t1NthmTuwarY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TP20egEt/uPvTHR1aplMUJmDPZDubZDXkR2YblVodv6wSpjuMTZu1FGO5OHvEMM4A
	 LrU9brGacUYDviwnx8slzXON2maVVThqfOc1hE3li/2vBX1RWaaNPbTSzdwMSBdBOW
	 4lgnpxmTmZ/emBSRL1zuBJDVoDz0WJfzMkg11QfCF1y+HGSxxFuloVzQ+bsihJDC7V
	 3G3t6KzIWU3GIwyrN79c3U+U9/aCXoSh5CCqfzfspmwYw9XX/2z77WpfLhgBoIcdLB
	 5izDP+9yGQfbuBzCAsp7hiVHgsdj8qACvtzOjny9kdj9yCmPa2kXA+CCekxya1Wyqd
	 /KcntQQwPnmVQ==
Date: Mon, 7 Dec 2026 13:14:16 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ajay Neeli <ajay.neeli@amd.com>
Cc: peter.wang@mediatek.com, James.Bottomley@hansenpartnership.com,
	krzk+dt@kernel.org, bvanassche@acm.org,
	sai.krishna.potthuri@amd.com, beanhuo@micron.com,
	alim.akhtar@samsung.com, linux-scsi@vger.kernel.org, git@amd.com,
	conor+dt@kernel.org, mkp@kernel.org, radhey.shyam.pandey@amd.com,
	michal.simek@amd.com, stanleyjhu@google.com,
	devicetree@vger.kernel.org, srinivas.goud@amd.com,
	can.guo@oss.qualcomm.com
Subject: Re: [PATCH v3 2/2] dt-bindings: ufs: amd,versal2-ufs: Add reference
 clock
Message-ID: <179667085635.2488028.6779816154131734067.robh@kernel.org>
References: <20261127042649.1449496-1-ajay.neeli@amd.com>
 <20261127042649.1449496-3-ajay.neeli@amd.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127042649.1449496-3-ajay.neeli@amd.com>


On Fri, 27 Nov 2026 09:56:49 +0530, Ajay Neeli wrote:
> Add the reference clock supplied to the UFS device.
> 
> The AMD Versal2 UFS controller supplies a 26 MHz reference clock to the
> UFS device. The device bRefClkFreq attribute must match this frequency.
> UFS 3.x devices default to 26 MHz, but UFS 4.0 and later devices default
> to 52 MHz. A mismatch causes timing violations and link instability.
> 
> Describe the reference clock in devicetree so that the UFS driver can
> obtain its frequency and program the device bRefClkFreq attribute
> accordingly during initialization.
> 
> The reference clock is optional, as the binding previously described
> only the core clock.
> 
> Signed-off-by: Ajay Neeli <ajay.neeli@amd.com>
> ---
>  .../devicetree/bindings/ufs/amd,versal2-ufs.yaml    | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

