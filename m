Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926324;
	b=JVz5rrJMIJRgp0slt8m7DCvMvdldsbojEhSB+l7mTylfUL+WG2DQuo1XRHTNGtt/01+Q
	 jlHts8xjUl0M7CdasHcr3xwAXioGnoJIlzH/voV8ekT21BM6NS6Rpeb2zYd3xBKnUVp0k
	 a+Uf7eNEt/Cm2ov9Sz7R20aP8hycIISEo2ayTS6wqN6i3ZSG930kWmQHipkibzsqxf/WN
	 ZHVYQturF7/z7C136TiE/vA7duzkka2xXOB+rphLgjy1GEVoKp1hkn4CQ3ps/i+s/CCov
	 xhfIV7TKGSWOY+SXVos/ChGbKglUXlIrtaPtZypiU5FR35t3iW7anAFvZLlz1jEPswA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926324;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=27RWNJSgiF3FFX4AXZ4g7oSagoq+07hbxU+QlWSrD80=;
	b=z0JuT6kc4UrlGF0GjPnpg7TfvMDgPFlz+OTF+uue9h9NR3ioX2v0LohdJ7fNHJjska0I
	 vfdpsiVJZ7UT7kh33nw5V1bkI/LI7Vs9JuldtbjE8F1YFizWAnS6c4PzNXsNVb+3bs4FQ
	 TNtsmwWCbmRzylkRHe7jQxqvRZCyZhWyHNz1WnEDD9xDkLgrgXLTTpletNLCuSzYWXOo6
	 MamHnVte1YwXmD92KipkxdL1SnQ66tyIAeNwIOtUx3tBDjEZRZpEiwKWkt33OKWQl9H9V
	 tLcKZmL3ktQlcQ0tNMcpmmgeyA7XHvZy53JL50nc+AocAqUvJBzkjYRSM7w3r+dRlzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LGD/vs0E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9A1606A31A;
	Tue, 22 Dec 2026 07:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGD/vs0E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 716681F000D9;
	Tue, 22 Dec 2026 07:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926323;
	bh=27RWNJSgiF3FFX4AXZ4g7oSagoq+07hbxU+QlWSrD80=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=LGD/vs0EmwJ1hzKb1BCyEucJRmpeSjAvPeLSal0pncTXy/fQcMhMMKHdRd9eLYFsR
	 sPTAz9PLgKZaKB764O3v1Y1wCkisy9edRNAOWZV0ZK5QJc0Q/ntLGQOCeuUNTjYSAx
	 FZF0DQ/RGeMw/a2H3Jpp28vK8lsOTj9zh+2lyJ2a16cnfV5hViP4JdPr3H0NDrg+cU
	 XSpCu8ysj0aIjPklrXdbAiAx4DlcILibvxBlkd+ySrmK3G95BHvQSmk1Hfo3J+yk6B
	 0jwwmah6MDpbTa2Jkg8XFZ8Gad13tSrLmDuc+s491rakAo3gOtad25AQ6JjtRcOtHF
	 aG63rlqF/9zLw==
Message-ID: <07ef0793-a944-46e1-8867-9ae490b019ba@kernel.org>
Date: Tue, 22 Dec 2026 16:58:40 +0900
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
Subject: Re: [PATCH v2] ata: libata: move ATA_FLAG_SAS_HOST out of
 driver-reserved bits
To: Frank Vladmir MacBride III <frankvmacbride@gmail.com>,
 Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org, John Garry <john.garry@linux.dev>,
 Jason Yan <yanaijie@huawei.com>, Mikael Pettersson <mikpelinux@gmail.com>,
 Tejun Heo <tj@kernel.org>, stable@vger.kernel.org
References: <20261219230845.568664-1-frankvmacbride@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261219230845.568664-1-frankvmacbride@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/20/26 08:08, Frank Vladmir MacBride III wrote:
> Bits 24 to 31 of ap->flags are reserved for flags that are private to
> the low-level drivers, but ATA_FLAG_SAS_HOST, which marks the ports
> that libsas creates, is defined as bit 24. Three drivers use that bit
> for a flag of their own:
> 
>   sata_sil24    SIL24_FLAG_PCIX_IRQ_WOC  SiI3124 in PCI-X mode
>   sata_promise  PDC_FLAG_GEN_II          second generation controllers
>   sata_svw      K2_FLAG_SATA_8_PORTS     8-port controllers
> 
> libata therefore treats the ports of these controllers as SAS ports
> instead of regular ATA ports.
> 
> Move ATA_FLAG_SAS_HOST to bit 3, which has been unused since commit
> 3696df309971 ("libata: remove ATA_FLAG_MMIO"), and leave the driver
> flags where they are. libsas sets the flag and libata tests it by name
> only, so nothing changes for SAS ports.
> 
> The collision was found with an LLM-based coding assistant (Claude
> Code).
> 
> Fixes: 5067c0469c64 ("ata: Add a new flag to destinguish sas controller")
> Fixes: 4f1a22ee7b57 ("libata: Improve ATA queued command allocation")
> Cc: stable@vger.kernel.org
> Reviewed-by: John Garry <john.garry@linux.dev>
> Signed-off-by: Frank Vladmir MacBride III <frankvmacbride@gmail.com>

Applied to for-7.5-fixes. Thanks!

-- 
Damien Le Moal
Western Digital Research
