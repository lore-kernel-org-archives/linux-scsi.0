Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249857;
	b=Ik6whcauqf4pIv19F1YnaEQPDZTk5J3c2IKFDuAc7fbOI0/R6laDoFczEb+1PZST1nCT
	 cpkYy7CxKlwTNiLJs+il3XGsk+zPpJZUMQsEvHCvQp0vOY1fzJTy6mBVZByFOUE0+bYBE
	 RNIw207CCnJYP+kOWdbBqGYTgQ8EnwPhIejXnsjGvMxHpb3FkkfRNtNWUnG7b/+Lnt5wj
	 pwwb+hElsfczLXflNrmykTMaJNn+bKlU3s+oRiYgefIR5au94lc4i0SOCwczZN3mD1qN1
	 0FqSCCmYLhKrpHpRfn5ZPGqHZVDBVaoBOlDDalbBdT5GiW6iuewGyE6tNUdXqwbZ8Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249857;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=hUQWcL3HSpEJRcniHdeB2kinJrMFMGnrhj2LxC83hoc=;
	b=B/BaBnhWqr5AvQe2KC94FRvgJC4rZQnruGcWzRl1KwtKguiMqu8tLUy8MxanB+O2l3tC
	 L8Y3GCnbIbcayUD1BKD/sJd6HG+0StsJgqcVhLTk4xnTGvGBdEqDAWQOe2njgjZ28+kfN
	 2wIcK7IxH0c72UuoDKATnyH/jUSn2hraRgFHpz3eApx5UyA/YjetrCxin6fvqXM9jXKlc
	 Oedj6CsW7Jj+UTfkHsz9Zqrv0jqR9laasLAFO+las2WRWqN48ayUREVqmy3x5w1uw9rlR
	 Yr1IgKVp0B7A4dA96dQLSzJkSGaagBGyrhqiAU/lK+JnhNHLNTIQQZaufGLgJpw6cWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffHoj5Gh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B97606A322;
	Wed,  2 Dec 2026 22:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffHoj5Gh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A42DF1F00893;
	Wed,  2 Dec 2026 22:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796249856;
	bh=hUQWcL3HSpEJRcniHdeB2kinJrMFMGnrhj2LxC83hoc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ffHoj5Gh3JCMawkTKQ0EgvBZw8GboORt3Tz5sLvIS1rHZyOYp8KiXdC/8Ix+W9dfC
	 zkmemqdvC0ah2U/PUJVRAPgDewhW5opSjCu4TDWa1EKygZFOWosy0yn0w6qs0nkE97
	 w9tNEPfJB8G2pADAbacB6zH4JqcbZcg0kvmnSD8GUq5t2+j2FDUWUL9CqkFbdsOWiM
	 b2kIxtUFcUUmKhWl4fnbIKi9pujOem/bP2mdpmhCPF41xks1kFspquh9rZJw3/Vqct
	 skASBX8QBP+lMpfKHj8Itd/fwFrzjbUhAmllc0g89PG8n3fjX8Gr+cCyvKSz5wN2EK
	 +RcBAlKDP5O4w==
Date: Wed, 2 Dec 2026 17:17:34 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: Laurence Oberman <loberman@redhat.com>
Cc: linux-hyperv@vger.kernel.org, Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Jake Oshins <jakeo@microsoft.com>, linux-pci@vger.kernel.org,
	Michael Kelley <mhklinux@outlook.com>, stable@vger.kernel.org,
	Asher Kariv <askariv@microsoft.com>,
	Mukesh R <mrathor@linux.microsoft.com>, njavali@marvell.com,
	GR-QLogic-Storage-Upstream@marvell.com, linux-scsi@vger.kernel.org
Subject: Re: [PATCH v3] PCI: hv: Hardwire PCI_INTERRUPT_LINE and
 PCI_INTERRUPT_PIN to 0
Message-ID: <axCY/jX7dfT4AwUf@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261202144345.275647-1-hamza@kernel.org>
 <5eb3294725c5b0be0d397aa830baec13341320ca.camel@redhat.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <5eb3294725c5b0be0d397aa830baec13341320ca.camel@redhat.com>

On Wed, Dec 02, 2026 at 04:06:19PM -0500, Laurence Oberman wrote:
> On Wed, 2026-12-02 at 09:43 -0500, Hamza Mahfooz wrote:
> > Hyper-V Discrete Device Assignment (DDA) does not support legacy
> > (INTx)
> > interrupts.
> > 
> > The current code recognizes PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN
> > reads and forces a zero value, but only for 8 bit reads. If a 16 or
> > 32
> > bit read overlaps these fields, they may be returned as a non-zero
> > value. Fix this by recognizing such overlap, and forcing the
> > PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN bytes to zero while
> > retaining
> > the adjacent bytes returned by the host/HW.
> > 
> > Cc: stable@vger.kernel.org
> > Fixes: 4daace0d8ce8 ("PCI: hv: Add paravirtual PCI front-end for
> > Microsoft Hyper-V VMs")
> > Co-developed-by: Asher Kariv <askariv@microsoft.com>
> > Signed-off-by: Asher Kariv <askariv@microsoft.com>
> > Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
> > Signed-off-by: Wei Liu <wei.liu@kernel.org>
> > Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
> > ---
> > v2:
> > - Fix a compilation error
> > v3:
> > - Capitalize "Hardwire" in the subject. (Michael)
> > - Add description/comment clarifications. (Michael)
> > - Also hardwire PCI_INTERRUPT_LINE to 0 for 16 and 32 bit reads.
> > (Michael)
> > - Emulate 16 bit reads of PCI_INTERRUPT_LINE/PCI_INTERRUPT_PIN, and
> > clear
> >   the low 16 bits of 32 bit reads instead of writing through a char
> >   pointer.
> > ---
> >  drivers/pci/controller/pci-hyperv.c | 11 +++++++++--
> >  1 file changed, 9 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/pci/controller/pci-hyperv.c
> > b/drivers/pci/controller/pci-hyperv.c
> > index 824cf27e85e6..05a528df7a51 100644
> > --- a/drivers/pci/controller/pci-hyperv.c
> > +++ b/drivers/pci/controller/pci-hyperv.c
> > @@ -1213,8 +1213,7 @@ static void _hv_pcifront_read_config(struct
> > hv_pci_dev *hpdev, int where,
> >  		   PCI_CAPABILITY_LIST) {
> >  		/* ROM BARs are unimplemented */
> >  		*val = 0;
> > -	} else if ((where >= PCI_INTERRUPT_LINE && where + size <=
> > PCI_INTERRUPT_PIN) ||
> > -		   (where >= PCI_INTERRUPT_PIN && where + size <=
> > PCI_MIN_GNT)) {
> > +	} else if (where >= PCI_INTERRUPT_LINE && where + size <=
> > PCI_MIN_GNT) {
> >  		/*
> >  		 * Interrupt Line and Interrupt PIN are hard-wired
> > to zero
> >  		 * because this front-end only supports message-
> > signaled
> > @@ -1256,6 +1255,14 @@ static void _hv_pcifront_read_config(struct
> > hv_pci_dev *hpdev, int where,
> >  			mb();
> >  		}
> >  		spin_unlock_irqrestore(&hbus->config_lock, flags);
> > +
> > +		/*
> > +		 * Make sure PCI_INTERRUPT_LINE and
> > PCI_INTERRUPT_PIN are
> > +		 * hard-wired to 0, since they may be included in a
> > 32 bit
> > +		 * read, which is skipped by the above emulation.
> > +		 */
> > +		if (where == PCI_INTERRUPT_LINE)
> > +			*val &= ~0xffff;
> >  	} else {
> >  		dev_err(dev, "Attempt to read beyond a function's
> > config space.\n");
> >  	}
> Hi Hamza,
> 
> No objection to this change.
> 
> For the record, it affects qla2xxx under DDA. The driver uses
> PCI_INTERRUPT_PIN to identify the physical port of a multi-port HBA,
> which selects that port's NVRAM and WWPN. With the pin reading 0 and
> every function presented as function 0, all ports get port 0's WWPN.
> I described this earlier in [1].
> 
> Nilesh (Marvell, Cc'd) has a qla2xxx fix that reads the physical port
> from the ISP control/status register in the HBA's MMIO space instead of
> from PCI config space, so it is not affected by this patch. I tested it
> today on an ISP2281 with the DDA conditions simulated (pin and function
> forced to 0): with the fix each port gets its own WWPN; without it both
> ports report port 0's WWPN and the second port never comes up on the
> fabric. Nilesh will post it to linux-scsi.
> 
> Since this patch is tagged for stable, the qla2xxx fix should go to
> stable as well. Otherwise multi-port QLogic HBAs in DDA guests on
> stable kernels will end up with duplicate WWPNs.
> 

That sounds reasonable to me, espesically if you have hit the qla2xxx
issue on stable kernels.

Hamza

> [1] https://lore.kernel.org/linux-hyperv/<your RFC message-id>/
> 
> Thanks,
> Laurence
