Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426622;
	b=LO7n2+xtMHryq+tRbnKYCFNW8WJ0MrmKtEBgZhFkeCV9U37WexhXXUf8L1+XhR2azsIq
	 JaMi+JsMicEkBY4f8oL2kyeXusoGDydjt8k9MWcP1hSK5cvCwsEv2/qyjPazRsxMwhsDr
	 /bwuPe8Z4l6xSnYKZ0+S2peGRTNSxwpbIE7HseLIKQKPGvEZbCug770N9s1YklsHntNUE
	 OwyVl3hlFgUitHJxb6eVQyKoPU1rdRXqQXw3UcXxDkAIbnBBG6XTS7yEt1D9luXveQRi1
	 gevbIOay36V9Q/KXcAuCMjFnhl7vIXYJDCry7YThGDAAcOQskVD2J7Wk4iClM9eVVsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426622;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DILPIT5/4ixqj2rxJxNzUnNJfSfFwbG9Azyij71oz88=;
	b=SZ2mdFKi3cWKu6H27NGrPbOfZ0ofyjQPF2HBbLfXpBI4Wqf3SRQKOehZ9mLPKeAcVJHH
	 llsUKbLKyaTh1GRI0sLTtAMyYr/r0EYorCVakYgg5v8wF/bJ4283OYNsZlFwB+LkpvP9/
	 rT2TaMc1yZ+/NCQh2sFlQcV52hoE2yqYePFZJGqVM7wIQ4pl1CK09cQs4B6vmRWnqpPCT
	 tW6M/lsW3n2ns/G6PDZ2jjpU/0NstMmvef7UFoy1Sa84qXAHpIEqXx0qCnYNJ5Hg1qdu2
	 QMHd4Q5q3nl4DvFE/gqNGOYW5epcCmqFvM9B3eOVrvCruuRfM+qq/8KOAp3dJF1qmrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e62O7Xn4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD55606A69A;
	Mon, 28 Dec 2026 02:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e62O7Xn4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1656B1F000DB;
	Mon, 28 Dec 2026 02:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426621;
	bh=DILPIT5/4ixqj2rxJxNzUnNJfSfFwbG9Azyij71oz88=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e62O7Xn40ZfyxB07OhEjIaIudEnXQl8Pz4QkHJf2oq1r4VeAX+qS06qq6+EwnsZAN
	 N7HrllevBqT0yAik6BmY92pOeRfsUwYYnqe/GPRqBA6G5iCx1lCEQn6ZrDwkFCsJWg
	 5WsP+DXYqR2fiGp05filtKUMNa/0qUHMT/6ytkqo1Paw9+DP9kqF5a1xOfFn9oocHX
	 P6VrXsd8v5rqQA+OIedPqr3trkjW7CvHNDywrh9vuZMB9BmbyjsdjSh19YnAzxelyy
	 UsZ8qO5X3+wQPMUd7yHjbSbV55kJ9m/aMqH2bMolACTATFc5v2iT+srumRofpmAXxm
	 FKvs192qsGYiw==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Nilesh Javali <njavali@marvell.com>,
	Manish Rangankar <mrangankar@marvell.com>,
	GR-ETH-Storage-Upstream@marvell.com,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Ian Rogers <irogers@google.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] scsi: bnx2i: Copy isid_lo and isid_hi separately in bnx2i_process_login_resp()
Date: Sun, 27 Dec 2026 21:56:38 -0500
Message-ID: <179788642769.1776527.17600218823806889503.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214181252.528192-1-irogers@google.com>
References: <20261214181252.528192-1-irogers@google.com>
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
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026 10:12:52 -0800, Ian Rogers wrote:

> bnx2i_process_login_resp() copies the 6-byte iSCSI ISID from the login
> response CQE with:
> 
>     memcpy(resp_hdr->isid, &login->isid_lo, 6);
> 
> assuming `isid_hi` immediately follows `isid_lo`. In
> `struct bnx2i_login_response` (drivers/scsi/bnx2i/57xx_iscsi_hsi.h),
> `isid_hi` follows `isid_lo` only on `__BIG_ENDIAN`; on
> `__LITTLE_ENDIAN`, `u16 tsih` sits between `u32 isid_lo` and
> `u16 isid_hi`. As a result, little-endian hosts read 2 bytes past
> `isid_lo` and copy `login->tsih` into `resp_hdr->isid[4..5]` instead of
> `login->isid_hi`.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: bnx2i: Copy isid_lo and isid_hi separately in bnx2i_process_login_resp()
      https://git.kernel.org/mkp/scsi/c/e9eeb9739955

-- 
Martin K. Petersen
