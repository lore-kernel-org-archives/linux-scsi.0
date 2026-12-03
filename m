Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300673;
	b=cY4Db0pFr9yMz1kb1mTA0AeLV/81dhdXVM5leiS/wsjjtex2eUKah4HV/B06kAyklvwT
	 LUOY/0HbP/3kTbeGQG82eXPxdJX+MktzDHmTubhXDN1s95/4ergwWOSsMUFlvXaUhR24o
	 AAtq+ns2MRzYkFR5fyicWP36aslb5BtGLr9q/KuwyH+lzIdix+hgQW8sPdzeqJkfI2tsh
	 BKkMaJZCtgjZqbrgaj65bU8dOzJ646ZmVk71W6+09uV+2cPj0jfpl5LFiP6bJ45Qe4C9k
	 n35MPDnlLiX0nK9ve2IelDizIDjhsTrlt6rP3fqt1OXdsnkH/XEA4e+kj3fT38IuxAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300673;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PGKIhSVqgw0X8HFlImgtamSKG5PhpO2FqCBk39ZAYEM=;
	b=M1UlhiXKBYRksgPT1Wj1J0U2+hYXf3bSn5fulqKzM+0XCVresx3BGF9GH8J+3NPyYf6i
	 +8K5NOxj/AFAQa09YNetNjhVOpOEzPGGKah6OHiGCdW2DXGu2cXKdKMb/Ogr9X70Zq2an
	 xWg8Bjf23f9KsHbvoyKKow0+QEqbqRG3JqfNqQ1pMx77Ykov5ae1rkFz07GBp4+Wu2WuX
	 3wnjZ5AOgiPMJH4Z2HktzDKy+Xck3mA3Cwo+RrLhNGulAckZTkboY0GkDYE/DpplIMebu
	 MWGORqLdRaI/Su+PuZm1oo3e8ojKurQVtz1UXHKXpy9al7juv3ZjmkSjOX0TujDRxcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ng8mbJBO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F83F606A333;
	Thu,  3 Dec 2026 12:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ng8mbJBO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D96E1F000C1;
	Thu,  3 Dec 2026 12:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300672;
	bh=PGKIhSVqgw0X8HFlImgtamSKG5PhpO2FqCBk39ZAYEM=;
	h=From:Subject:Date:To:Cc;
	b=Ng8mbJBOutTrkVQQTIB5uSKdjS2iSwIcPBDHG3gnLKKihjMeYhvgC2uFcyc0AEiAu
	 4pDTlsKrAdKbEStkP/qaT63CD8vl6IE5TaR3SsbljWao8LLN2Xcsb+bOgLAnts+UB6
	 pYhROa6UgExbamMB0WD33Ht6b+Y5KqXhLG2/ckd5McYrmAb5LdcMEyfWbIb+GSZz6z
	 rz/yU6pPGRfMUQGtNZYy3aJqKzEQ3rCFTTEndnLbaPNVEnSxFbKRfg+x6jytX/HRKp
	 qHpjRxn/lugaaqot4eC2jkIhtjSYPEMkKtsKTFNqv6PD0BZyRr7/gIAihk1r3v2cGo
	 PnqKne6flPeOg==
From: Yixun Lan <dlan@kernel.org>
Subject: [PATCH v10 0/2] Add UFS Host driver support for SpacemiT K3 SoC
Date: Thu, 03 Dec 2026 12:23:51 +0000
Message-Id: <20261203-08-k3-ufs-support-v10-0-d7120b1be330@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23RzW4CIRAH8FcxnEszDN+e+h5ND7CAbm1cA7ppY
 3z3sprUbeA4hPnN8OdKSsxjLGS7uZIc57GM07EWDF42ZNi74y7SMdQDgoAKFEgKhh44vaRCy+V
 0mvKZDsZzMFEwGZHUvlOOafy+o+8fj7pc/Gcczgu03NiP5Tzln/vUmS33Hr4G7Pgzo0CZU8Jx5
 xma9HaI+Ri/Xqe8I8uAGVcE9lacq0uFBK4cOhTMNAR/EgZUj+CVAK6T54huCL4hxJOwtb9DiEr
 UZoc+WB14S8gVwbpbyCWLJINmiQHq0BBqRSDrEdWlXGirlXGI1jaE/iMY9H9EV8J7bgF0StbFh
 jBPgvUfUgOikXuUymoMQTSEXRHYjdNWItQMogerAvu/xe12+wXVPxlJ3gIAAA==
X-Change-ID: 20260605-08-k3-ufs-support-c8b308e415e2
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Avri Altman <avri.altman@sandisk.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, 
 Jennifer Berringer <jberring@redhat.com>, 
 Trevor Gamblin <tgamblin@baylibre.com>, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Yixun Lan <dlan@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5028; i=dlan@kernel.org;
 h=from:subject:message-id; bh=6Q3sxZ1kf5txHps45wmV5g66Pe//XcIJ4KNyqENSniY=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrEV9vnQQdHuY7zsNHE0V3RKyFhniPLb1SeBCDZ
 jSKwWieScSJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaxFfbxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+23lQ/+OntAv2lDn7PvY4X27yTyWqH+Viqz78aqYPGJTwqP4irov+QZB/J7f
 sNjRmyhLVz+fIQzj/gxKDwwY72n4gBCZW94ImUuJ1R8NPBHm6+b3Fzt8sPdwNQMbgOKvEAWwGaK
 KlhNjZum2hEQE4lphCDw3wwicKJ3j1c/viOReECCUsXKyfi4trPTcwQDAJ7hVHab6pEJAQPGT4g
 yW/DaY7Ej8OsE5R1QF4d6euTh+98q2Z5ehG9FtWvvuxd1cd2h2fr0a2LHuibmJjDYnFvc8TdVns
 qJoXdlK8lTFz+bUEI717AIUGar7Yb+LtYx77MDOxdxcaX28jj29n95DybJ60XPv4HifvBujViu7
 PgOjnQEQCvW7GrJQcROATwEHuojaoIBnW+RgsXVJni0z7NYQed508fgl1jCwfTM8tBlYK1CLlPq
 YaRSj/g8T/Eo1EQs5pJe+EKPZNCc6NA73WVlyRPcZfIZroEh8PlT252SSMlIZOYw+UFHhrJxkkL
 aeOfHhjsGzSmNME0z3WYKHqHEs1FyEBl99XQgQ8GFwaTjONHrZCfKTQTGOnT0FZ0LDaJWEBLoPi
 m6tfE2ENczet+tgj+H/xs2XoaqBCOKCvnGdc2YihENzsqDx9rqkXplduKHWVxju26+ohWVwZRr5
 EysNaoTFM7BbXuZSuI63wbq3gDFcu8=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55

This series try to add UFS support for SpacemiT K3 SoC, the controller
components consists of System Bus Interface Unit, UFS Host Controller
Interface, UFS Transport Protocol Layer, UFS Host Registers, Device
Management Entity (DME), Transport Layer, Network Layer, Data Link
Layer, PHY Adapter Layer, and M-PHY Interface. A more detail functional
block diagram can be found in SpacemiT website, chapter 9.7.3 [1]

The DTS patch has been dropped in this series [2], and will send
in separate series once this patch accepted. For people who want to
test UFS driver, please grab the DT patch from version v5 [3].

Enable UFSHCD_CAP_KEEP_AUTO_BKOPS_ENABLED_EXCEPT_SUSPEND,
This allows the device auto-bkops to be always enabled except
during suspend (both runtime and suspend), with this feature,
the BKOPS interrupt (log below) isn't reported anymore.

[  806.710763] ufshcd-spacemit c0e00000.ufshc: ufshcd_bkops_exception_event_handler: device raised urgent BKOPS exception for bkops status 1

Link: https://spacemit.com/community/document/info?nodepath=hardware/key_stone/k3/k3_docs/k3_usermanual/09_memory_storage.md&lang=en [1]
Link: https://lore.kernel.org/all/20260918-belligerent-succinct-kraken-7fa592@quoll/ [2]
Link: https://lore.kernel.org/all/20260916-08-k3-ufs-support-v5-3-1f5d71f1027d@kernel.org/ [3]
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
Changes in v10:
- clean up some unncessary documentation comments
- fix check of ufs_spacemit_uniprov1p6_init()
- drop header files and macros
- drop a duplicate tag
- Link to v9: https://patch.msgid.link/20261128-08-k3-ufs-support-v9-0-d27deb096d1e@kernel.org

Changes in v9:
- return check of ufs_spacemit_dme_set()
- drop spacemit_ufs_set_dev_cap()
- log ->saved_err 
- sort macro definition
- Link to v8: https://patch.msgid.link/20261116-08-k3-ufs-support-v8-0-e3b256972dd4@kernel.org

Changes in v8:
- enable UFSHCD_CAP_KEEP_AUTO_BKOPS_ENABLED_EXCEPT_SUSPEND
- rename to "ref_clk", see explanation in patch
- add delay between enable clk & deassert reset
- respect bRefClkGatingWaitTime, add wait delay
- drop comment of ufs_hba_spacemit_vops, which got CI complaint
- rebase to v7.4-rc1
- Link to v7: https://patch.msgid.link/20261002-08-k3-ufs-support-v7-0-bb39007ff9ae@kernel.org

Changes in v7:
- check err return value of ufs_spacemit_quirk_host_pa_saveconfigtime()
- Link to v6: https://patch.msgid.link/20260921-08-k3-ufs-support-v6-0-3479768a2299@kernel.org

Changes in v6:
- drop unused macro and dev_req_params
- use global PX_xx macros
- fix axi clock name
- drop dts patch
- collect tags
- Link to v5: https://patch.msgid.link/20260916-08-k3-ufs-support-v5-0-1f5d71f1027d@kernel.org

Changes in v5:
- adjust clock names
- add runtime power support
- collect tags
- Link to v4: https://patch.msgid.link/20260908-08-k3-ufs-support-v4-0-22aa2bd97d3b@kernel.org

Changes in v4:
- fix clock and reset settings
- drop function which retrieve value of tx_lanes
- propagate return error of ufs_spacemit_dme_set()
- check return value ufs_spacemit_check_hibern8()
- drop call to ufshcd_vops_phy_initialization()
- handle compiling warning if CONFIG_OF not enabled
 add __maybe_unused to ufs_spacemit_of_match
- Link to v3: https://patch.msgid.link/20260806-08-k3-ufs-support-v3-0-037fb322acdb@kernel.org

Changes in v3:
- collect tags
- fix dt-binding warning reported-by sashiko
- fix low freq in opp-2 table
- fix err checking in check_hibern8()
- propagate err code in link_startup_notify()
- update documents for event_notify()
- ufs clock driver is merged into v7.3-rc1, update cover letter
- Link to v2: https://patch.msgid.link/20260725-08-k3-ufs-support-v2-0-45036a2a2418@kernel.org

Changes in v2:
- fix missing interrupts property
- move ufs node to k3-com260.dtsi
- convert freq-table-hz to operating-points-v2
- rework reset_control, fix header and drop global variable
- drop dump_host_regs() debug interface
- converge and refactor dme_set() operations
- massive reduce of busy delay() loops
- drop vendor specific hce_enable_notify(), fallback to default
- drop unused member from struct ufs_spacemit_host
- add COMPILE_TEST support to Kconfig
- comment style fix
- Link to v1: https://patch.msgid.link/20260702-08-k3-ufs-support-v1-0-1a64a3ab128f@kernel.org

---
Yixun Lan (2):
      scsi: ufs: spacemit: dt-bindings: Add UFS controller for K3 SoC
      scsi: ufs: spacemit: k3: Add UFS Host Controller driver

 .../devicetree/bindings/ufs/spacemit,k3-ufshc.yaml |  56 ++
 drivers/ufs/host/Kconfig                           |  12 +
 drivers/ufs/host/Makefile                          |   1 +
 drivers/ufs/host/ufs-spacemit.c                    | 602 +++++++++++++++++++++
 drivers/ufs/host/ufs-spacemit.h                    |  60 ++
 5 files changed, 731 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20260605-08-k3-ufs-support-c8b308e415e2

Best regards,
--  
Yixun Lan <dlan@kernel.org>

