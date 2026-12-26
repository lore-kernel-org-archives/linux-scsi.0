Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798258608;
	b=lLdSBPiY5izggsPK0l/FDHdw5/++fR3iW4GMMZQns7lahxp/Rri3ZVgsa/sc5rbCGnwB
	 NaXcYwG9Vc/JBVU4QelUW6SsEKr0Y8KEJJEDS6qzejhat6m3a+xbZ4jqfCMdJbcSZAXOf
	 qhUXsedzQKW1OfRadQkMITWwa0T9Y0x7+igS7yOvYfamFVZf4/OxSDYlhUwOTM3JcYi6Z
	 ab597k5DoGQegKDbJkdec/mfVEo+cLAAlxpMXCTuA7wLGdNGBaUb+SiRxnnbsx7eYU9hM
	 Zw4aUmo9Ql3gxd1BhPolVBgBT+Rkn/MvI3SbJtERZMprwG8WMoio5HIhk0je9bvO0Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798258608;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zWjcrEtTLkj/QLZriVnvyp+e/sfxMHldgzxtDRMWY/M=;
	b=iegXWJmBiRG+H8a3k1ys8/1yQJh19oASMflzIOgVL4YcybgtTjkQLhUY5FGIDq22lHAB
	 L+53WlqJoM3iy+BK/P1WykKI/sMPrRYU3xAF/QIvqP7OeH9615oEO5Bq0/+oc05JuTsWm
	 6RbY9hblowpQ9CamMQs92VNbQYkkUk3btLGRi47P1MB2wUrhazZV0eOeABlZVh6A7Mkj1
	 XyQspcSyuixYRoC+/PGIgURbYvpT2xwabEGBvL7z8SU6Hi6Y/5m0JlxWnMOG18Fks0OWZ
	 f/LQXIHY2Qi3e45/Fk//Ml2sS737tnm5lsmg3MINrjmJIy6sRw1Wi/2JdjDLdbBs5ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RgG/hkb6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD01606A31A;
	Sat, 26 Dec 2026 04:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgG/hkb6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28B6A1F000D9;
	Sat, 26 Dec 2026 04:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798258608;
	bh=zWjcrEtTLkj/QLZriVnvyp+e/sfxMHldgzxtDRMWY/M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RgG/hkb6r7DoO4IIcdqPlR6NcGPU4uecZ6tyIwK4qK7G/5BJdc1ll2OuwtsWAH3rx
	 ZSZdj0qe/zTvZQtjvhmyGzpw+hErwm/b0qa/Tk5fA8D3slyGVldm+8n474v8CXZVy+
	 IzKlLrFAlAGQr/jSvPKhxmm4ZnmH40SvVbqn7mvyOhh0Hjv71vn+dFJyqViQ4jfyjp
	 R0BB3tMFDVaefUdMo0un09rdpwXJPiOf/GNv4qB7y9lsOU9n8RMZBCWAUrZBbsy0PJ
	 3KJGia4aExqg8JacDs3noB9wv/qxnDqCg4FsI7fWxQ3BwHeccWl4GX4SMwCS/f8mVZ
	 rO8veFfE6XJGQ==
Message-ID: <3fda0ed2-5cd2-44e1-b2ec-881e2af0577f@kernel.org>
Date: Sat, 26 Dec 2026 13:16:45 +0900
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] scsi: leapraid: disable the device if requesting regions
 fails
To: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>,
 Dongdong Hao <doubled@leap-io-kernel.com>,
 "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K . Petersen" <mkp@kernel.org>
Cc: Hannes Reinecke <hare@kernel.org>, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261225171036.1132541-1-hmjm081106@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261225171036.1132541-1-hmjm081106@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 02:10, Hezekiah Mogere Joseph Mayaka wrote:
> If requesting the device's memory regions fails, disable the
> PCI device before returning to avoid leaving it enabled.
> 
> This also prevents cleanup from releasing regions that were
> never successfully requested.
> 
> Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
> Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
> ---
>  drivers/scsi/leapraid/leapraid_func.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/scsi/leapraid/leapraid_func.c b/drivers/scsi/leapraid/leapraid_func.c
> index 573bccf1a4ce..b2c70d6c0b45 100644
> --- a/drivers/scsi/leapraid/leapraid_func.c
> +++ b/drivers/scsi/leapraid/leapraid_func.c
> @@ -6946,6 +6946,7 @@ static int leapraid_enable_pcie(struct leapraid_adapter *adapter)
>  	if (rc) {
>  		dev_err(&adapter->pdev->dev,
>  			"Failed to obtain PCI resources\n");
> +		pci_disable_device(adapter->pdev);
>  		return rc;

There are other error returns after this on in leapraid_enable_pcie(). So wht
not the same treatment for those using a goto?

>  	}
>  


-- 
Damien Le Moal
Western Digital Research
