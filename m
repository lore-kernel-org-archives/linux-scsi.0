Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890292;
	b=zQHgeKKlnK5dwtqOWGzKWRHjJKJPTxb3dFVTmlIqWxAj5XC9MLHhV7f77DTYktwzalfX
	 qkCHfsI8jM+6gg+9WO1/Bti8AHyYqEf33N7vKRdLE4bGdFev6FwUPCTJulR0g9+KFlmPF
	 xioB0LmzMqlpYOntJVX30R4cZp/rWsRDUJsRciXVaMzZvl1dNsNAmgnppAYsNrd6OIGbx
	 +3xq1roAJXX9A2rsW4Vu2juX7h3kuzKDU/IJJVijZS0K+HcHt4K9TPVMbY3XtrB98nlSL
	 Vb57Z1ey2bVTqIsUvZEXcNISOTP6G9e3p0MD8MHdsyHTK81jX+qcv6MQC0cJtRiDeaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890292;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=qweSInLRL68TASi76PyFupmDzbyX5WAkr9O5Wm7IWxM=;
	b=B/V31KZSb+FYXm5jcd+y3fckxMO15SKp14LM5Yu2aRfUCK9kAFciHxc0igu4I4gBZ3LW
	 P6SUkoaa+4+p5/GO+iGsFeery/hY56XSpzksUnudwLQ2Vat3ph9sEE3L6CiykSGKh1rhY
	 IAnpHL3sETgKqs9Dnn3Yh2uQZgnyRP0wYkuRWJzHcy1jAq7hZM0cUhL/p/02KzFfb7ozo
	 cOX4VxnwIa53jtFFMtSoOK/147HbvURSgeaWw3GAiezJY8QxG36fSpnroT0UwJnAyOmIs
	 krPMLgG3fJafewhquRyh38PuwH8ys6iprCw6gCzzRJksf/bZJO53TvfXupz68SjxBSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7whEYJp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B742E606A31A
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 21:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7whEYJp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25481F000D9;
	Mon, 21 Dec 2026 21:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890292;
	bh=qweSInLRL68TASi76PyFupmDzbyX5WAkr9O5Wm7IWxM=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=R7whEYJpJbbbImNrs866WbE0dYF78njaqnollUX2p4Oe5PH6LIVH6yu2XJ9+4FCni
	 LxEbyQPr/OrXbr41wgjGYO6IBZuYefbQA6mb19uTncuk+bDdPEMx9y5BCaZNvVdimq
	 dSTt/x5IOATu4Drh7fmIIzCqz0i447x8o+JexlBBCFxEQKMP8fMBnABKUamWewin9i
	 Aad76Yt9CQHePy8tAHAaY2igHwp0d59Wpt31qEckxdZW5PgJeJ23FIUoOjCgNAplLG
	 /HXaE4UPvZTOc7tYUbzHhvIVV+MAjSMOCxtePoAz2VstvsjbJXG+MoKpvts5pbWDgD
	 mVYZNxS1USUgQ==
To: John Garry <john.garry@linux.dev>
Cc: James.Bottomley@HansenPartnership.com,  mkp@kernel.org,
  linux-scsi@vger.kernel.org
Subject: Re: [PATCH v2] scsi: sd: Drop signedness checks on freeing disk index
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261215092601.13997-1-john.garry@linux.dev>
Message-ID: <yq1qzfaxpn9.fsf@mail.kernel.org>
References: <20261215092601.13997-1-john.garry@linux.dev>
Date: Mon, 21 Dec 2026 16:58:11 -0500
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


John,

> Normally the SCSI disk index is held in scsi_disk.index. However for
> native multipath support, the SCSI disk index is held in
> sd_mpath_disk.disk_index. In addition, there the scsi_disk.index is
> assigned to -1 to indicate that no index has been assigned per
> scsi_disk.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
