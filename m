Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911343;
	b=ATbr3dUj256zTRAZKNfQrEEyHu1Wm0XLcIOHZETsVWJR6GfgEottwR/udkMNu2Egslkv
	 Nr6O2xSpxM3qR0yU9zNU0bZ5sp7Yam4QN9qjr8RqU2i9zqUnjdji+bXCAXTmo1pcTIkrS
	 3cBAwdOHLQYcmf/69mYwrCSpA/qDBTlrbT/4vhRk1lU0DzYEg4RKbCBeHy5Ydo8k59mPt
	 wKQ3t/b6SlfVjz3pc5YU9tkSoLiFRkIR2cfxcWuy5EcQ3sQyy4zt7vsxpA8p51fm03nUJ
	 lXicmBlki0ALIU2gAQBhXTBX6H8ENN4l32GuGUUnMDi6qSejdh8my9AhqCSNyqvHCEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911343;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yM7OJ92yJQQeeS4ptQ2J5xSM4aFth45hf/M3g7yn0fU=;
	b=uGOqIHpCSjKWC/Ep79+jVFCwFK60MhT6Fnt3CxMDQ1uSpH//Rby249u0rYuo8TwC9j9a
	 nHV/5GVei5t301sZOwmp4jKvCSZivCoIQhenrpfuNRNWmdFy+dsb65Oi1llMiGjU71wPR
	 1j9xdy3Mv4tdi5PTI3YSvRSOfrTIXWMtACgLpSWsJnaeBKioJ9jePlCraq94XagszPdao
	 3tc8BUsdGY5KDke3IEHhbEpW5LGMIKxoK+MHpH/PpaJP/I74ECDn+kfu8fqnjNaoWZMgK
	 pVum2PZjsYXP3WB0AhmkB3urHFyNolyfqhPIDIzUbBZEiArFNX5/6Y6buPEdc/9/ncg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HoNo0z5C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2579606A31A;
	Tue, 22 Dec 2026 03:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HoNo0z5C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 824981F000DA;
	Tue, 22 Dec 2026 03:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797911342;
	bh=yM7OJ92yJQQeeS4ptQ2J5xSM4aFth45hf/M3g7yn0fU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=HoNo0z5C3SciIOtFl/GHotFBTxDI5oa/4evt4p8OCgHkd7EQJKE2kXl15vLxUYGTV
	 NOXr/62qW0Foe1ZrobcohK1WtivKCpSxiymYucagdyxSJ1hZiTwvYTK+XHckuuTBqa
	 8RL4aNfkEXd7gYDjtfnQWxQO7emkSRXcyZGeWu4t9wKTfU8k/i2YHW6MlCnFw33VUT
	 NVyydY4C3XqqPoD5LmtRcGLJFws5Pue6PRDepMNBesV+rluSbNJUfkGkfz8CMtG3Kt
	 h8juVzrL1epmDN1gxCTzWPUkF/PAgKksuLJ7O19Rg2LhXu9HKlgaT/wiFW9Bl4Gwc8
	 bDo9RLgAyq3rQ==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 00/20] PCI: Index saved configuration space by
 offset
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev, 
 Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
 Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
 Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
 Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
 Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
Date: Mon, 21 Dec 2026 22:48:44 -0500
Message-Id: <179791132439.2593083.15168874456076528964.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2669; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=y/hA7OUTKIoU5b+ffaPImibTLFgMWytyzxSsAyBGgaI=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfMrPjyOm/L1DjmVQNNRqICayez4miF5Fcp0z
 wQ4DOzxGc6JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaynzKwAKCRC7dyhM23N6
 3g43EAC/XB1big7cmzLG3TJl9NZiQtVDeK+xjAJjWflyOao1XGgcv+xEY6EMAZ0M2oP/RbDrPNP
 dG4hIAEt+qgXWslj3Jjo3iQD81hhdjCxpxgkqIYmQmiveUHh89U6tUnSOvArLj9OanSgl0z4xV+
 cx/+WRk+tPvSsVNAEo3y5tJman4WrKZrTRR4IvH9DlrcnLYXLjQTJ9O5PGnA/3SJ9tLQsLAPH/G
 mjJyKM+3NpMN1UflMCyuTdIByE9y3qoFf0H3zhV9nhbpgwBlg+sb2d5OSLISbcbpDHs3TaBV+aI
 sUTirsyGwjDV75/yw0YQEAUXW9eH73rtK+cv61zEEeBNcLJIpFbOYTuhL/MCXS4bzR6gFRvPLl+
 SPIiqYVfg5ZGQDwU55GR/bEQLbQLGRc1yS7nBa+un2l4hSU00d/p/napqnxbmSkw0Wrmi98ohHO
 1XWZfyig67OvcGQOmvfrlQIn8ZRXUvxYyRs0M7sPya57a2ve4es821yrE9ANIZw5WueAhyY6h4I
 p/EMpVHBuZGJR9zA1RYfc8bSBdxtONZovpq8F39q/KKYZRGQBre6t0Fmu0TZA36GhESBq5A9z9M
 n6vHV7dijvWX3hv8/ZSgE5gMsMqRKILDqaZdSZiCKT1ERp58Md6VbzhCbqHkO1EO0xLzmpm44q9
 4EvTNgbfUZrhC6Q==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> This series can be found on GitHub:
> 
>   https://github.com/dmatlack/linux/tree/liveupdate/pci/savedstate/v3
> 
> This series replaces the per-capability save buffers and
> pci_dev.saved_config_space with a single per-device store of saved
> configuration space indexed by offset, lays out struct pci_saved_state
> the same way, and adds helpers for drivers to preserve struct
> pci_saved_state across a Live Update.
> 
> The main motivation here is Live Update. VFIO snapshots a device's state
> with pci_store_saved_state() when the device is first opened and
> restores it with pci_load_and_free_saved_state() when it is last closed.
> A Live Update can happen in between, so VFIO needs to pass this state to
> the next kernel.
> 
> This is not safe today because the layout of struct pci_saved_state is
> defined by the kernel that produced it: which capabilities get a record,
> how large each record is, and what each word in it means.  Nothing ties
> a saved value back to the register it came from, so preserving it as is
> would turn the private layout of every capability save buffer into Live
> Update ABI [1]. Indexing saved values by configuration space offset
> makes the layout a property of the hardware rather than of the kernel
> version, so it can be preserved as a bitmap of saved DWORDs plus their
> values, and the next kernel can decide per register what to restore.
> 
> [1] https://lore.kernel.org/linux-pci/aukvTvnfyAvahb51@google.com/
> 
> The same change also makes saving and restoring capabilities simpler
> and more robust:
> 
>   - Capability save buffers were allocated at ten sites (plus one
>     hand-built by a quirk) across three phases of a device's life, and
>     four of them (AER, DPC, PTM, TPH) ignored allocation failure, so
>     nothing in the PCI core reported which capability went unsaved. Now
>     a device's saved state is allocated at one point during device
>     setup, and a failure is reported.
> 
>   - Each capability's save and restore routines had to walk the same
>     registers in the same order through a buffer cursor, and code
>     elsewhere had to know which entry held which register. Now saving
>     is a single pass over a bitmap of reserved registers, each restore
>     routine names its registers by offset, and the common logic lives
>     in one small helper library (drivers/pci/saved-config.c).
> 
> Outside of the new helper library (about half of which is comments),
> patches 1-19 remove about 180 lines.

The series looks fine, as agreed it earlier, it should go through PCI 
tree, but the live update aspect is OK.

-- 
Pasha

