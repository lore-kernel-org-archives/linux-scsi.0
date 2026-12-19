Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681223;
	b=oM2H0JDkgqcW4Pti1orMGu5IV/ZfAH3kcG4XFfiB5XyHOVtNhfwl2b2WF27xHO+W+mgR
	 /H82NNBdmK0Ore0m1wq+opou18WwHgBfN4Y8P8esBgtSAy/NVTKrXw9PShYOKBfnaVxLg
	 tMk/v+vKv03xLtqamAXAkjT0f2MKzsa7Y+UhhWHebV0wp83BwEG4almZ6pV3wWXbQ0DZT
	 B20mYsxnZ30B8wnB9On9ElJ1Y3Krn++BXHjKc39p5TLSeIbZLwIyPA0IJPbtMEUtyZz88
	 xEvVw/qv8EvE1en6GBp37/DEjlV/EeCzixxdM9n9vmx0Ypv4WAqsWGSMrVen6XV0K+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681223;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZAmepTkuWHcZpuzKiO7Mxju9PoznhWV8OSXOwG+edv4=;
	b=W6WRelsZW2mb6b2pNgGr8/pHUqgz41/AKDdeBJIiiZ3F5wfFHKeLAxKw/bQdWRndIRKh
	 1151bVr03+IxAThd+NCz0R+Q6RPpb1mK+Im3AWsKosno+3qpAkSwQgcckkuuzIKQIzHMo
	 AkUI6OAcEmm8tD8DfWtihhTDrlCP6poeptMF65764tm1NQmZrvpM0sIvm2strgATrgbnH
	 xfuZFzQ7whb1UXMdI3edTxoFs08owwMRHRer5JNLvkG0UI06VkK4UTE1OEm68e9G0+Eah
	 jLnUKepIrmq9pJVWoHhD8+/46ifDTivR4lqzpCiKeDntigh9VJ+Db/vbyW/Wil79sXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1Q8LHqE2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EEB606A32F;
	Sat, 19 Dec 2026 11:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1Q8LHqE2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2401F000D9;
	Sat, 19 Dec 2026 11:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797681222;
	bh=ZAmepTkuWHcZpuzKiO7Mxju9PoznhWV8OSXOwG+edv4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=1Q8LHqE287J/q2DD4iOsGXsOTIb3Hdncamb6wG6JMJfO7Mh7sai6u7IAjMGO6VPG2
	 UFEjBxg4cRoCtW+imE39c2calbfounqt3A6nTIdZOqsXyVF111xHv5qdJx6zLhhGCe
	 qD0SgFDNUIwR2T2jdjwft32V1ubozLqRuLSUHP7M=
Date: Sat, 19 Dec 2026 12:53:02 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jaemyung Lee <ldc.jml@gmail.com>, lsf-pc@lists.linux-foundation.org,
	Jaemyung Lee <jaemyung.lee@samsung.com>, linux-scsi@vger.kernel.org,
	linux-block@vger.kernel.org,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Avri Altman <avri.altman@wdc.com>, Bean Huo <beanhuo@iokpp.de>,
	Hannes Reinecke <hare@suse.de>,
	Jiang Jianjun <jiangjianjun3@huawei.com>,
	Andreas Hindborg <a.hindborg@kernel.org>
Subject: Re: [LSF/MM/BPF TOPIC] UFS driver architecture: defining block and
 SCSI boundaries
Message-ID: <2026121929-emboss-arrogance-86d4@gregkh>
References: <20261218085617.1492482-1-jaemyung.lee@samsung.com>
 <e8211af2-e9b7-4ea0-8349-b32683dffbb4@acm.org>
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
In-Reply-To: <e8211af2-e9b7-4ea0-8349-b32683dffbb4@acm.org>

On Fri, Dec 18, 2026 at 07:17:58AM -0800, Bart Van Assche wrote:
> Hi Jaemyung and Andreas,
> 
> Below is a summary of the problems with attaching a standalone UFS
> driver directly to blk-mq and bypassing the SCSI mid-layer, ordered
> from biggest concern to smallest concern.

This is a wonderfully complete and detailed list of reasons why this is
probably not a good idea at all are here, but I've dropped them all for
the most important one that you have highlighted here that people seem
to always forget about, and you rightfully point it out as item 1:

> 1. Userspace ABI breakage and incompatibility with replacing ufshcd
> 
> Linux requires stable userspace ABIs, and UFS has a large deployed
> userspace ecosystem (Android, ChromeOS, automotive, embedded):
> 
> - Block device paths: moving away from /dev/sd* (and /dev/block/sda*,
>   by-name symlinks, Android fstab/vold, and udev SCSI rules) to
>   /dev/ufs* breaks existing userspace and boot configurations.

This alone should be a non-starter.

If someone really wants to, for a new storage target, make a new set of
drivers (like nvme did).  But don't attempt to move existing devices
from one name to another.  We did this in the past, and it was a MAJOR
pain and broke many people and we were screamed at a lot.  Learn from
our past please, don't ignore it.  Updating kernels should "just work"
and if you can't use the same user/kernel api/names (and no, you can't
steal the existing sd* device node names, sorry), that should have
raised major complaints from everyone involved here in even doing basic
testing on systems.

thanks,

greg k-h
