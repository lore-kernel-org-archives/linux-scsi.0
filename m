Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911481;
	b=AoufWelXcOQ+o/821M/Tb42YOzgMv9NcJ6RUnmyUwSfZzTY70rcVFm5Rzp/3xqR813jf
	 jfErMiLD1Tvy7X2ihPrayiQmHDdnvKUpz5g/qkNadHywlgcwOOPH5oL0WfEX280Wr0dKn
	 py6VnQJ4FkvO8ei68LvPT0tZn76W+gueJREbhf7WGNWPCLR4JA+TNT4IkseD30I2c+bTU
	 zE7PkWxWIbzIPpk+aQATkUIHojRtTVjwcRx6FFOcrgRLM7rkdf5mvFVtdKK/lC1BGkdpt
	 pZ7PeN7WQIR5RAZ8i7jQLjfqRxrEHeXiF0CFQWf+kuGuRvxiJJCW1gNAqDao0Kiv+tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911481;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=0pmgBc3Hgz5MGJ6E4+vlkkJqlUZ8Cezz9wErJu323jM=;
	b=mVHcdXkTc03/rITJibQxS3zqAiGNspQlz6iOtY34qv/ppYFMNOfNjEfHLS8QpOIMLTXH
	 o9h4ejZmBP0O03Cr/6tDEgefrwZsLZH4U0qN9iqIZUeJKZqla/HFtmTfAuj64mA6180lw
	 pzJLOPomchG01kJlnjzzh2IEr7mQm2IE6MV7qrnzkjarfiUV9lDwxGg1Yk0eErFUreoWv
	 BaxHkY0TPgo1s7YIRT22xZVgxm62Wj2rAkG78+amF2tqxjnK/ntU1nkKdOII07xcR4wj5
	 T6kn1sXIBl4g2oSnEcKFL5kd10bVM5vP7G7jOVnJFH4Qql5oZy5ZIGzlPHnWlq/VYfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yl1NvZTt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9915606A31A;
	Tue, 22 Dec 2026 03:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yl1NvZTt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37CC91F000D9;
	Tue, 22 Dec 2026 03:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797911481;
	bh=0pmgBc3Hgz5MGJ6E4+vlkkJqlUZ8Cezz9wErJu323jM=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=Yl1NvZTt+T7qqNgbv29NtOnYA16RcY4TW1w7XMP1j1lwbtufE0t56e2dgsHln4cQf
	 /DOaThehXaTmVNo+fMh52ULzG2l0zUSnA73+oEGKCHpyOH7lcH1+pzOAVwu4k/ZqRF
	 LcQLCJ1MXQXtHuHEpvHWc2EtmCuMAqfOE7mqt4uhXQ+cZEEE79tmxWlQCWMQy1qFr1
	 l7lrKlTfzJOseZrbK5/5sh8Jj/MQpMvj2VfRoFWlx1Vy+Cp2W6l8bb6Onl9m4J9g91
	 ee+jh/edcF658g3qKyTEFboPf60R5ii69WrUGFVVNbbAa6aez9TC2NULEAnmFW7Xiq
	 3LeU9HuYrSOsQ==
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 22:51:18 -0500
Message-Id: <DNQYFEXO8M19.2BZFQH3VI9R19@kernel.org>
Cc: <amd-gfx@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-mm@kvack.org>, <linux-pci@vger.kernel.org>,
 <linuxppc-dev@lists.ozlabs.org>, <linux-scsi@vger.kernel.org>,
 <liveupdate@lists.linux.dev>, "Alexander Graf" <graf@amazon.com>, "Alex
 Deucher" <alexander.deucher@amd.com>, "Alex Williamson" <alex@shazbot.org>,
 "Bjorn Helgaas" <bhelgaas@google.com>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, "David Airlie" <airlied@gmail.com>, "James E.J.
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Jason Gunthorpe"
 <jgg@nvidia.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke"
 <jrhilke@google.com>, "Kenneth Feng" <kenneth.feng@amd.com>, "Lukas Wunner"
 <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Simona Vetter"
 <simona@ffwll.ch>, "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Vipin
 Sharma" <vipinsh@google.com>
Subject: Re: [PATCH v3 00/20] PCI: Index saved configuration space by offset
From: "Pasha Tatashin" <tatashin@kernel.org>
To: "Pasha Tatashin" <tatashin@kernel.org>, "David Matlack"
 <dmatlack@google.com>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261215215406.985352-1-dmatlack@google.com>
 <179791132439.2593083.15168874456076528964.b4-review@b4>
In-Reply-To: <179791132439.2593083.15168874456076528964.b4-review@b4>

On Mon Dec 21, 2026 at 10:48 PM EST, Pasha Tatashin wrote:
>> This series can be found on GitHub:
>>=20
>>   https://github.com/dmatlack/linux/tree/liveupdate/pci/savedstate/v3
>>=20
>> This series replaces the per-capability save buffers and
>> pci_dev.saved_config_space with a single per-device store of saved
>> configuration space indexed by offset, lays out struct pci_saved_state
>> the same way, and adds helpers for drivers to preserve struct
>> pci_saved_state across a Live Update.
>>=20
>> The main motivation here is Live Update. VFIO snapshots a device's state
>> with pci_store_saved_state() when the device is first opened and
>> restores it with pci_load_and_free_saved_state() when it is last closed.
>> A Live Update can happen in between, so VFIO needs to pass this state to
>> the next kernel.
>>=20
>> This is not safe today because the layout of struct pci_saved_state is
>> defined by the kernel that produced it: which capabilities get a record,
>> how large each record is, and what each word in it means.  Nothing ties
>> a saved value back to the register it came from, so preserving it as is
>> would turn the private layout of every capability save buffer into Live
>> Update ABI [1]. Indexing saved values by configuration space offset
>> makes the layout a property of the hardware rather than of the kernel
>> version, so it can be preserved as a bitmap of saved DWORDs plus their
>> values, and the next kernel can decide per register what to restore.
>>=20
>> [1] https://lore.kernel.org/linux-pci/aukvTvnfyAvahb51@google.com/
>>=20
>> The same change also makes saving and restoring capabilities simpler
>> and more robust:
>>=20
>>   - Capability save buffers were allocated at ten sites (plus one
>>     hand-built by a quirk) across three phases of a device's life, and
>>     four of them (AER, DPC, PTM, TPH) ignored allocation failure, so
>>     nothing in the PCI core reported which capability went unsaved. Now
>>     a device's saved state is allocated at one point during device
>>     setup, and a failure is reported.
>>=20
>>   - Each capability's save and restore routines had to walk the same
>>     registers in the same order through a buffer cursor, and code
>>     elsewhere had to know which entry held which register. Now saving
>>     is a single pass over a bitmap of reserved registers, each restore
>>     routine names its registers by offset, and the common logic lives
>>     in one small helper library (drivers/pci/saved-config.c).
>>=20
>> Outside of the new helper library (about half of which is comments),
>> patches 1-19 remove about 180 lines.
>
> The series looks fine, as agreed it earlier, it should go through PCI=20
> tree, but the live update aspect is OK.

Forgot to add:

Acked-by: Pasha Tatashin <tatashin@kernel.org>=20

--=20
Pasha
