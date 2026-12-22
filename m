Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797918205;
	b=Xadlhgkr/aXTPXR2LkXkS+C6D1HRDvykOAHXkK0lfcSu2wOKbfoLbhPa4xl0tcNIrNTd
	 SatVBE3xhO4XpazisXfJUKtcZ7Es6+C0PXBdqaDcLwqOmY6LGAqjt3ntvEYsqfq/P07bC
	 Lz9O/gQNkoLOuDaBMD6mLIaombowMvTlu8VaPy7+oFmDCh5xCzVeKl94zGeHJ10VigjHW
	 A4GDOS9+mYqvLwUYfwE59G1QMTavOHT6iJLK++jpUIchTPZBFjugZz/W5SjW29egm4R1h
	 kzSic4vCfZ6ubyD7fQm7okzJe9Uc3Z7KXQ1a7LRKXn4NKIF1hWWCFojJUcyReC5utag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918205;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=HoxgNqP3f0zzeMu/ByEsfVxRVA1PcBw1qOrROUCZj7s=;
	b=0rcjeu3/2PBryiBPS4qKCZWuw4FoFg19AwU2ajDIXnT4F0qsZnW6DeKWnXUyPFGg4tPg
	 s5oZV28ArWg/8CXpyI+xstMXsNv38CQnvkHxqeC2IEP6MZfhKbI30neeAMpX2rkJyZj1P
	 8yuqMuxVS2VauteUjuiWKleeV55rtICny6pvz+Uhp4WpUfnOvgHRdl8RjsClIVErmKPX8
	 t8RvjaUJozAPhIeRjX9bovRsAjjzkWgaF7U1PNAGxjLJgo6uiflRyhOOTg8IhN1tYt11q
	 PRNlcpZPH9dgH+UanXcB3l1EwoeBzRC+BBODIBx3HGcKayrfjiqc5TgEApVSqh/odVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwYVf5bT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB1A606A31A;
	Tue, 22 Dec 2026 05:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwYVf5bT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2A7D1F000D9;
	Tue, 22 Dec 2026 05:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797918204;
	bh=HoxgNqP3f0zzeMu/ByEsfVxRVA1PcBw1qOrROUCZj7s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lwYVf5bTVD2UWW2ZXelT7sScxh0vcwzbl7xEAOX6npj4sxWJSljTJgKOKHTobasnz
	 aVtbLtFq7lOSgZJV5Who7AggQ3FjbvigfLo1TKbfCmT1Gn7+Kw31N0SY3jXm3YcylO
	 qBtMYHMxT0m3MSkv+/WZZdBnLlbv3Nyy/6GONqF/cS1XPV1sE2Xa2I42L8euiJsJIV
	 ikHvYk90wpAaCCYjPFbpehwN4UWsLG9kU17bLFbv1WJNu73f/gEyOpeoJp4jXGv68I
	 nTF8XxBxacP4thasJjB4m+4I+SVeWXpjL7NMUPMAFTOsIqJHBgOkqsWlDSzvUePGgq
	 m2otZul8b2k8Q==
Date: Tue, 22 Dec 2026 11:13:15 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3] scsi: ufs: qcom,sc7180-ufshc: dt-bindings: Document
 the Camano UFS Controller
Message-ID: <ayoN46mtoMeIExx7@debian>
References: <20261218-camano-ufs-v3-1-cdd219ce26e8@inferno0230.in>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-camano-ufs-v3-1-cdd219ce26e8@inferno0230.in>

On Fri, Dec 18, 2026 at 07:34:21AM +0000, Aditya Choudhury wrote:
> Document the UFS Controller on the Camano SoC. It is compatible with the
> one on Milos: it has the same clocks, resets and interconnects, and like
> on Milos the UFS PHY loses its state over system suspend, so the
> controller and device have to be powered down. Use the Milos compatible
> as fallback.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
