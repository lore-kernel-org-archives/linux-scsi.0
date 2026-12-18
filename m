Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638224;
	b=WJQL13E/RV0urzImNlLzGhNPOWIOoNBvKlDuvbD+ahyY92GKZfAL+/hsLI7FNxudMtgX
	 8Jk+oBcuSOVSkr4gwI5XUYrRInNtPPQRPA4SCLk0e+/QJnbXg38HgdtGvQueEpgIQv0ZQ
	 gOYMhDyc79Nrkby0RKxOHE/D7WBtIlndLOX11jydo6kCqymHTUAl/Mif1sfcainfZgeBU
	 fFRo1YOQoih0GjSGscodKkx3dqrG45CYXdQ7I8uTETVOwPla9Hb+ThoRPI2uq1RhFQ4GE
	 3WRhD3O54R977fhVVimyHnG3sgdOIwf1nT3GEsX2a05mFHRLoMGtQZzq850uL5818mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
	b=TOVx3f8GKOr9YC8ztwGL3NfD8tPj2isbDZ6y1uiuMfKl8T0AZ6y4HVr6vzdb9qrAvZ7V
	 eniSBVsapXAI6JEfZTY+0K4st51etiRoHmyJJGmQfb0X8GB9sxibxqzpT4+EfngRQXeDT
	 KCqhw3Zya9xv2eQx3RUtS1JBizAVR5L3Mn1znjYC1+q+wiuS+er1tHb6VxNMHMisArg7Y
	 YQJvYudn4yrgAKRrjRhGJFjd/lSlUR33UTsp/V3Hb2z0MC6HgjmXHFSorvQjdQ7uemokg
	 AUdiuTcysWMmRsrXsFk/CBRvyBksKJqntZZuMArNiQ5+Ds6DjgFmHQg1cO+dP5ZI2Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ILsqaTzB;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCF6606A32D
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 23:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DCF6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ILsqaTzB
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so18905ad.1
        for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 15:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638224; x=1798243024; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
        b=ILsqaTzBgTVZxHXXI0eg5EBQH+gX22vXXyK9mYDQm8KmqSAQt//CeExGrOhuHflGdq
         Z+DkvXZzUQgoIjUgCPUihdSDZB0e2yidfEsPQwqA3dYUfOiCboNxu7zlFiBN6wZTPr7o
         nixNkr2t9jL+qtrVd2XUPMQxrvNwj7dTe2YH2a3H9KVfKZ+LFWzmSc7b02rhcCQTa7pE
         9g2HRHhmPXsjB/1fy0Hqnwtrz75y94r+VKqNvOoumRegkqNGwfg3GuQQljLbFEZLghE2
         9thjEPe6YGwIJuAM+aNC9fhIgMbwOyoNEu9M1Hb2PJhPSv/VypUdtoVU7BhuxL/163rd
         jmow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638224; x=1798243024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
        b=HBfa+hmWqUmzPEKUQizBooo2EzoxLvYxqGYuE57It4ze6ptyqwYMViHPamiQ+Z7FU7
         0fvYPeJ4RGxUQ+oyOVMfTeh1BDPu5bF3PtBmm/boJe+fko9NghNe3q3FsqQC4qaRuuXi
         ZaFH+7MtJFVVLvQt5oCPWrT+SiJVH8JdfWFNsi3DMhR2Gq/uObRKUc1XvsID96tZXXiO
         L97c9zi1DJUHbe7A8QZvGFItr/6I4wR7QAuSOhdiuZvKoMejFuXBqwbnSzh6I8Usj8jo
         izaMMuCoW3lMOXAJ+BID0rIhk891diRb2MlNv9SD1iah0jQOoqyXH58QiVBMleVmFo+6
         xJ9Q==
X-Forwarded-Encrypted: i=1; AL+hErFgBetmihapZcZNy8WO3E9On5fjLZj44ScSRxYRQHRkRXwAAWaTNpne9+TqJ5Sw3ffAl4uwXGWeU7U6@vger.kernel.org
X-Gm-Message-State: AB4q+uEhVVjuSb5CclWZUVcuuRhSW8hAL67EZYi1WeWiBSHQOxq0itPz
	ufC6d1Z/w9OrkwEjgcQUAtqxrzIK8td7g9BhP6MnMH0C+Y3g43L45I3CLQfPZEWolQ==
X-Gm-Gg: AZFdTZc8KHuA6xagvUhGmFNFe/n3Q+JgpjqTbA5VgdYYfrNd/a6nL0R7Q+S7d0pmoTb
	B5BrDTRLe0nIOdls3dJKyGRKEe2Q4o8r6oNBmiwv7kHZglrM1tmuSC1t9bgMerQSgFwzcUCHXSs
	dbrZtwVeASU84x4DfYCplbL19T/LrZ1rtktHlKHHZveaTbsPMqTa40nP5HKPHp7M1RustTiuTVh
	1dO45fBaTGh1nja0FprLXpd19PYU8/5yxJZyshSX2Yjlq/lRXNtZwM0ucNOGu9bRcS8mMsm5+Gr
	1c0lz+zpaqenzGJuIJDeUjoDXh6hXJ1DgecaxVFj9k8Xx5S9OhmAzZN4V1vJ0cUjjzBdkLUjHPp
	IS294zakr0lbmdXWf3fZcu4uD3N/CHzGj1Q81Q90SVQIPRxlusm2VhRR766gYtOVFyOPCOZEUCA
	ZcO/psOstQHwoB+FkNhSl/a2H8wgMOFQvmGrdBsH2oI//vLU+c04o/XJJGmAMjjbrX2Ej9eV7ns
	3kSFFjhhBqco2ATVS+Zxf0PbD88I6UbljvrOZQ0VEb2b9DY0S++dP7G9JQuIe22sSYZMER0+hS2
	ZjVNHKuLwmG0Tx9mMVfRYl3LUGjnPgnMvFPV/Y9mb2kB/HPVpy0hZUjBHaDi5Bh79wtCJ3iqM8K
	BX1mHGZuTD3cqujBQhCog/1/g8X+rgmgx
X-Received: by 2002:a17:903:1a2c:b0:2dd:8958:f8d5 with SMTP id d9443c01a7336-2f581c84eadmr1105065ad.6.1797638223152;
        Fri, 18 Dec 2026 15:57:03 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm321506a91.6.2026.12.18.15.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:57:02 -0800 (PST)
Date: Fri, 18 Dec 2026 15:56:57 -0800
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, linux-scsi@vger.kernel.org, 
	liveupdate@lists.linux.dev, Alexander Graf <graf@amazon.com>, 
	Alex Deucher <alexander.deucher@amd.com>, Alex Williamson <alex@shazbot.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pasha Tatashin <tatashin@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Simona Vetter <simona@ffwll.ch>, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v3 02/20] PCI: Add accessors for the saved configuration
 space header
Message-ID: <20261218235326.GA2113214.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-3-dmatlack@google.com>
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
In-Reply-To: <20261215215406.985352-3-dmatlack@google.com>

On Tue, Dec 15, 2026 at 09:53:48PM +0000, David Matlack wrote:
> Add pci_saved_config_get_dword() and pci_saved_config_set_dword() to read
> and change the configuration space header that pci_save_state() saved,
> and use pci_saved_config_set_dword() in pci_std_update_resource() instead
> of writing pci_dev.saved_config_space[] directly.
> 
> The PCI core is about to change how it stores a device's saved
> configuration space, so code outside the PCI core must stop accessing
> saved_config_space[] directly. Export pci_saved_config_get_dword() for
> amdgpu, which writes the saved header back by hand after a reset.
> pci_saved_config_set_dword() is only needed inside the PCI core.
> 
> For now, both accept only DWORD-aligned offsets within the header and
> are backed by saved_config_space[].
> 
> No functional change intended.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  drivers/pci/Makefile       |  3 +-
>  drivers/pci/pci.h          |  2 ++
>  drivers/pci/saved-config.c | 56 ++++++++++++++++++++++++++++++++++++++
>  drivers/pci/setup-res.c    |  4 +--
>  include/linux/pci.h        |  1 +
>  5 files changed, 63 insertions(+), 3 deletions(-)
>  create mode 100644 drivers/pci/saved-config.c
> 
> diff --git a/drivers/pci/Makefile b/drivers/pci/Makefile
> index e8d003cb6757..55a32db2566f 100644
> --- a/drivers/pci/Makefile
> +++ b/drivers/pci/Makefile
> @@ -5,7 +5,8 @@
>  obj-$(CONFIG_PCI)		+= access.o bus.o probe.o host-bridge.o \
>  				   remove.o pci.o pci-driver.o search.o \
>  				   rebar.o rom.o setup-res.o irq.o vpd.o \
> -				   setup-bus.o vc.o mmap.o devres.o
> +				   setup-bus.o vc.o mmap.o devres.o \
> +				   saved-config.o
>  
>  obj-$(CONFIG_PCI)		+= msi/
>  obj-$(CONFIG_PCI)		+= pcie/
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index 8fc4b18738bf..f703a00a3e41 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -267,6 +267,8 @@ struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
>  struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
>  						   u16 cap);
>  
> +void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val);
> +
>  #define PCI_PM_D2_DELAY         200	/* usec; see PCIe r4.0, sec 5.9.1 */
>  #define PCI_PM_D3HOT_WAIT       10	/* msec */
>  #define PCI_PM_D3COLD_WAIT      100	/* msec */
> diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
> new file mode 100644
> index 000000000000..8c0addc496c4
> --- /dev/null
> +++ b/drivers/pci/saved-config.c
> @@ -0,0 +1,56 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Saved configuration space.
> + *
> + * pci_save_state() saves a device's configuration space header, and
> + * pci_restore_state() writes it back. Code that needs to read or change the
> + * saved values in between uses the accessors below, so that it does not
> + * depend on how the PCI core stores them.
> + */
> +
> +#include <linux/pci.h>
> +
> +#include "pci.h"
> +
> +static bool pci_saved_config_valid_off(unsigned int off)
> +{
> +	return !WARN_ON_ONCE(off >= PCI_STD_HEADER_SIZEOF ||
> +			     !IS_ALIGNED(off, sizeof(u32)));
> +}
> +

Nit: the triple negation 

 if (!pci_saved_config_valid_off()) -> !WARN_ON_ONCE(...|| !IS_ALIGNED(...)))

is a bit hard to read. Also, hiding WARN_ON_ONCE() inside the helper
shares a single once-latch between get and set.

Making pci_saved_config_valid_off() a positive check 

  (off < PCI_STD_HEADER_SIZEOF && IS_ALIGNED(off, sizeof(u32)))

and calling WARN_ON_ONCE(!pci_saved_config_valid_off(off)) at the two
call sites would be easier to follow.

Also +1 on Sashiko's note to include <linux/export.h> for
EXPORT_SYMBOL_GPL().

Reviewed-by: Vipin Sharma <vipinsh@google.com>
