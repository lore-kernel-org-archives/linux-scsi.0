Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405500;
	b=soUZ/buZq2KDsuITEtlg97JQPMPvmnUJdOPENSm1n5pk7bpvzRmnfqEoMsKJIqLepZuw
	 5uvP5+31iDU75QAI3dJISq4WYWF9ehEiXIqDb9XM2e2Z3tc8cP+1fN5S8G3TUv8G6vWZI
	 YllxctnKZSqnTeD0O2y3h6ixEWMSBiiBCFsVTEzvhBPQnfLL8GZ2d4rUFcJZgpRaAOG3t
	 7Yoh5HRU9ilrlF+rs0LyFVeFypuLDNBOtlyAUllDbmTUekrkJD1je7GPbLDydp2slO1Rr
	 sja1vZVDMJK0AcS/x3MEfp8Z0FgGrvh7c2Q//5cM/Zw+I+eQJrwBWF+8BK/qupK7ybw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405500;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=AfFKRoCTFXu+iR5EVk0b9jB8rt8jExONxPt0Cok0aWQ=;
	b=JZbQm6EQWH65Qsbyz+DLPu8Sm6uFXNKMWbsicCmsCRxZAQ4vYT6ropAUet/Gb3WOSeWa
	 /2wcKi/nmEyzV+gHsjNUIrN8hLQbBdI88ytwhgc1Dpb99snErAKc+AhoDnv9Hqy5g01pG
	 LYetEoiMBRIZPpkgxCaBAnfdnzsiu9EZLLnFlXU4LEDJQGruM2LNP3eXfK7LVDqgGV6R4
	 qt3vhrrBekWEYOgwo0m0eo6jWB/gE8n8OEuv85QajqVecRcEQhEoyho3lgmXy3AI0dlgq
	 OVYPDVDd6kaae8PxhikJ1Jd70r9uWftPQbbU0hcZKVufswSF+T48lJ0zJT5hscYYyhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGKvlH+D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D00B606A31F;
	Sun, 27 Dec 2026 21:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGKvlH+D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B36D81F000D9;
	Sun, 27 Dec 2026 21:04:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798405500;
	bh=AfFKRoCTFXu+iR5EVk0b9jB8rt8jExONxPt0Cok0aWQ=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=EGKvlH+DfvUZDklvrGoJzBYh+dbQQlbt/gpYXoIatFMMK0kjZlft/hSkrCT1XWAnP
	 6pAOnRj1nerKQFqr6q96MjTSbfjs0H7Et6gsTIXIirq4vJ7+rn0m2hfT0xlDHJeLGp
	 8ahP46SZZL6CqVk6TXSlsJMEnXqpZ1SVosYmjqVjz6oaOQhPzTAQ/Umoeb5Q9t2ymj
	 4va1hI0EQzNszVf4OMdl0UdqrbQY0LFccgmd0berH6kfAoh/S/7lWX7uJyVMlMT4t2
	 rT3ThtSIXjbwLEsXWc1S/T2mfTQV9la9+QKmNIcBYe3KM9X7ONiV778rZzJsd9owRl
	 kCGrlUGfmlhgg==
To: Luyao Bai <bailuyao1997@gmail.com>
Cc: Ketan Mukadam <ketan.mukadam@broadcom.com>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  Lee Duncan <lduncan@suse.com>,  Mike Christie
 <michael.christie@oracle.com>,  linux-scsi@vger.kernel.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: be2iscsi: Fix unbalanced BH disable in
 beiscsi_eh_abort()
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261220170013.3834399-1-bailuyao1997@gmail.com>
Message-ID: <yq1cxqmv3im.fsf@mail.kernel.org>
References: <20261220170013.3834399-1-bailuyao1997@gmail.com>
Date: Sun, 27 Dec 2026 16:04:58 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Luyao,

> beiscsi_eh_abort() takes session->back_lock with spin_lock_bh(). When
> iscsi_get_task() fails because the task is about to be freed, the
> retry branch drops the lock with spin_unlock() instead of
> spin_unlock_bh() and loops back to take it again.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
