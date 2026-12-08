Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717199;
	b=rAvkMl+trD9m6lrrxMOtl8QA0qHZi52Sq8OcpxW8c9Ll00Pxr7NisW1AqvawrKucH0Tj
	 xjJC/OHFiy4WUZIiiZOwS8lZuli67dYAPnJiwq8vFlSbVTwF6u7Aw39EAnFKxes1lPAtp
	 dV6m6srxhv0iYO2+zltSnpRqooA5SHXNQscDiDHb4oqFx8uiwYB9T1hVx6ArDsZYYjEBM
	 NteNkmY0ff9uGTr1swJm4UDK2P7S/pX8RwP5wgA8NvrWCgEtnVFHpj98mrhqa7QVizoWp
	 JNqxX3wo/nIoOmGs6bPMiFmt8n1z82kluQZwT/nHFUuFgCgX6rVj1ZD1SBwQQsREx1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717199;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Z5k62WIqnqvjpq3Z+mFGbaB38K/lkrW1uls8QVLu7mU=;
	b=VTPuGD7RHWWrauOpHSEqtrYF/txq9nOF5g+5rHk1/xnOc0k9oXiSUI/3PkXmdPxfJMF4
	 YsAmGuUmfmJOO1Z3hkBEz8FM3Monimj2DptQTZ/e3lKpxZ0mKeY5/ALKjpf1+Kw7VfeXu
	 QrtaF46QBK1ZmfalEt+tLT4EW16yRWnmBf4xXcyMPx1Prs75HF9G1LFmD/66VveSaLn6u
	 iOiXYbcKvXM3iZTuiP0eopTsXQwYEB95LeWDHOAhM4WTQAKS1JqZayjhCL9wVRk5gFe87
	 GiYjucQX++CGQODhJAUS/GPEOAXJK1iVVTyChQWOekbmHlRt2vO6WR4n3h41BR2bDjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hROeGVTQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C672606A31D;
	Tue,  8 Dec 2026 08:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hROeGVTQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08A9E1F0092B;
	Tue,  8 Dec 2026 08:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796717198;
	bh=Z5k62WIqnqvjpq3Z+mFGbaB38K/lkrW1uls8QVLu7mU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hROeGVTQZ5FpWWdaMxBItxay8E4BMsSTpwvxExdAL2twaCVn8xQ48IZd6rkfAn+Qr
	 M5+YSSl7EKJ0xW+uUS71tsTNR3r0ckxpdUsY1kyHhTZKgXdUBurKN/8k8pFmgZ51F4
	 QYsXajbu/pbLeZuy3ctLzt9kl9jUIHpbevDFl5/Xt5xEQgRsYD4buPWmeunfdvZw6F
	 xWf3SMU1+oOfR/4/H+jr2smtLWwRfbImCqw9N1f3UBkOyFyIq0TkdY7MCw7y+56Jnt
	 mR5T1m43xM2XTj8CgWCPBtZtc9AU1/1MhOr41oHE+NYFy3LTiKQK5zTnVw8XYE5MzT
	 tyCi4/iPUBswQ==
Date: Tue, 8 Dec 2026 08:06:33 +0000
From: Lee Jones <lee@kernel.org>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	MPT-FusionLinux.pdl@avagotech.com, Arnd Bergmann <arnd@arndb.de>,
	MPT-FusionLinux.pdl@broadcom.com, linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 05/10] scsi: mpt3sas: Advance prp_entry_dma by prp_size
 in _base_build_nvme_prp()
Message-ID: <20261208080633.GL12361@kernel.org>
References: <20261207105742.2643076-1-lee@kernel.org>
 <20261207105742.2643076-6-lee@kernel.org>
 <a9365afb-d211-4014-9b0a-9ffa06967224@acm.org>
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
In-Reply-To: <a9365afb-d211-4014-9b0a-9ffa06967224@acm.org>

On Mon, 07 Dec 2026, Bart Van Assche wrote:

> On 12/7/26 2:56 AM, Lee Jones wrote:
> > Commit d8335ae2b453 ("scsi: mpt3sas: fix dma_addr_t casts") changed
> > prp_entry_dma from a __le64 pointer to a scalar dma_addr_t, but left
> > prp_entry_dma++ in _base_build_nvme_prp().
> 
> Before d8335ae2b453 the pointer was called prp_entry_phys, not
> prp_entry_dma. Please fix that in the description.
> 
> > @@ -2359,7 +2359,7 @@ _base_build_nvme_prp(struct MPT3SAS_ADAPTER *ioc,
> u16 smid,
> > -			prp_entry_dma++;
> > +			prp_entry_dma += prp_size;
> >  			*prp_entry = cpu_to_le64(prp_entry_dma);
> >  			prp_entry++;
> 
> This change is correct, but it makes the chaining logic reachable,
> and that logic has its own bug. The page-boundary test above it does
> not check whether more data follows. If the last data page ends up in
> the last slot of a PRP page, a chain pointer is stored in that slot.
> The data entry is then stored past the end of the page. In the
> default configuration, nvme_blocks_needed is 1, so the per-SMID PCIe
> SGL buffer is a single page and that store lands in another SMID's
> buffer. mpi3mr_build_nvme_prp() avoids this by only chaining when
> length > page size.
> 
> There is also an existing problem: nothing checks the ioctl
> data_in_size / data_out_size against the number of PRP entries that
> fit in the PCIe SGL buffer. Large NVMe encapsulated transfers overrun
> that buffer whether or not this patch is applied. Please consider
> fixing both in the same series, e.g. by rejecting transfers that need
> more PRP entries than the buffer can hold, as mpi3mr does.

Interesting.  Thanks for your insights.  I'll look into it very soon.

-- 
Lee Jones
