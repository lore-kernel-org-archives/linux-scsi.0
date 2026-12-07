Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660474;
	b=nbVeUAJ4schJ9cbiCLba2/HyH0acf9dI5yBnWYWv+TEcXBixyOTyvxQFZ6oyUsMlcXiS
	 AVHE6zSWt7EbuXtH1WsNmbhxf5mk2oD792sqpopxUNADU1TrITc/3VBOo6C/DFp16JmRh
	 1Wg/nMUjBQgieBtbtaW2Wd75N2tykd7okwb9HEvwxlZLrTUV/jqyqFK9nV+Qkw+xUKuuZ
	 bQ1Yc0fiNFXCSq6+ztcIGHWSzG3XRbvn7gyytIws3SFXA+DvKR+RDTqyuxu7hJpzEMyFs
	 QVqNO1Uz1en5WRoNXoaT3E52GEpgtoxgQm1B7nQ8A6myLYg4UCamDp5c0tnllX1zgBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3JWlf7cvumZIZegziNL7yhnG4LbOzPzQA/A1UyESX4c=;
	b=GfgH7AUHL6XanBhiltatQbPWtVuQiHKSn3TU6aWMBb0R5Gp6otn6dc6uRnsW5Rz/Bcz6
	 YEtnbxo2vwBugyig5dF4SELC0gHLea3QSUsS6cLgA2sjyzkmesI16OMZZO0Aww4Pr6VJa
	 lqQlXIQvGuv/UQcwd3xvxkd4252nbECPrZw41zosGWf1nmjDVJtoC5uefgXfEinz78tvy
	 lR1y/H8h0stUA9WUFZGFn1i+Ya8iRxMh2wTqa/8iWxqjIn7ZedUuQXf4ItlUVGDiqyIbj
	 VedICj/Y7g76+ebLdWr7q0BUfqKzXyKlyOM4BUrVGHPPqruYwqvke1EvqAJ20EsJskg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=cEVzIkt8;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DCD606A31D;
	Mon,  7 Dec 2026 16:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26DCD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=cEVzIkt8
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jjnQx4Vdgzlfl6C;
	Mon,  7 Dec 2026 16:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796660470; x=1799252471; bh=3JWlf7cvumZIZegziNL7yhnG
	4LbOzPzQA/A1UyESX4c=; b=cEVzIkt8j2AN/p/5QKE5kv2QzvUNHM3i/vCGBW/7
	VrxbC6W80kx1BbjZC0FKnU7WdTHZaxszP0kT4tkqznbDLDdPZinXgBKJW5f8955W
	g48Q6z3hniLmGrCr9NZiNTLmfZtx1Dbfm8ul9PXZE4bjtkZxbzlV4lUCRvlXaU61
	wHcFHrr0jHdsvquf5olIezEIfqxFYgtQueDa29OH4NxEHymAWovJrKVywIKshyVV
	VzDq7qOt/fPz7RvhH7vgbOACrmgrnisdPzk5OU0GmTntCv8EB0EDhzdepG4aBGNb
	EPoLsL7QGPV82rczsCQNTX7Pe6UtOedpsqd0gJPAcWqbxw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 4Ipm1p8S5tss; Mon,  7 Dec 2026 16:21:10 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jjnQt46Q8zlfvpM;
	Mon,  7 Dec 2026 16:21:10 +0000 (UTC)
Message-ID: <a9365afb-d211-4014-9b0a-9ffa06967224@acm.org>
Date: Mon, 7 Dec 2026 08:21:07 -0800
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
Subject: Re: [PATCH 05/10] scsi: mpt3sas: Advance prp_entry_dma by prp_size in
 _base_build_nvme_prp()
To: Lee Jones <lee@kernel.org>, Sathya Prakash <sathya.prakash@broadcom.com>,
 Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
 Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
 Ranjan Kumar <ranjan.kumar@broadcom.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, MPT-FusionLinux.pdl@avagotech.com,
 Arnd Bergmann <arnd@arndb.de>, MPT-FusionLinux.pdl@broadcom.com,
 linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261207105742.2643076-1-lee@kernel.org>
 <20261207105742.2643076-6-lee@kernel.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261207105742.2643076-6-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 2:56 AM, Lee Jones wrote:
 > Commit d8335ae2b453 ("scsi: mpt3sas: fix dma_addr_t casts") changed
 > prp_entry_dma from a __le64 pointer to a scalar dma_addr_t, but left
 > prp_entry_dma++ in _base_build_nvme_prp().

Before d8335ae2b453 the pointer was called prp_entry_phys, not
prp_entry_dma. Please fix that in the description.

 > @@ -2359,7 +2359,7 @@ _base_build_nvme_prp(struct MPT3SAS_ADAPTER 
*ioc, u16 smid,
 > -			prp_entry_dma++;
 > +			prp_entry_dma += prp_size;
 >  			*prp_entry = cpu_to_le64(prp_entry_dma);
 >  			prp_entry++;

This change is correct, but it makes the chaining logic reachable,
and that logic has its own bug. The page-boundary test above it does
not check whether more data follows. If the last data page ends up in
the last slot of a PRP page, a chain pointer is stored in that slot.
The data entry is then stored past the end of the page. In the
default configuration, nvme_blocks_needed is 1, so the per-SMID PCIe
SGL buffer is a single page and that store lands in another SMID's
buffer. mpi3mr_build_nvme_prp() avoids this by only chaining when
length > page size.

There is also an existing problem: nothing checks the ioctl
data_in_size / data_out_size against the number of PRP entries that
fit in the PCIe SGL buffer. Large NVMe encapsulated transfers overrun
that buffer whether or not this patch is applied. Please consider
fixing both in the same series, e.g. by rejecting transfers that need
more PRP entries than the buffer can hold, as mpi3mr does.

Thanks,

Bart.
