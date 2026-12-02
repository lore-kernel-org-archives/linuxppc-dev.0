Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED2E8606A68A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdLl5HTA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfl9X4YYdz3bpd;
	Thu, 03 Dec 2026 04:29:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25" arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796232544;
	cv=pass; b=B8DuLI9tra1EwoUa2l6x2kZgBWs9URHp1WKCPxTAeuHDPqeokp8/4XC2ZtkYC0sxA6YtrytuEC603bVg+Rlh7x/20XoWWRJLIC/c7g3DXs8qlfRdHRSLUTZNPRZhkwm0EusaRSrvKp6mWjRrApmS/YpSr4aE6KwkBK7yDiFplWHvd5z6m+Dhm3xFpf5mCN+zp92a7O24OEMNIVaVe5/mroiR8Qlcey4ORaXBIwQ5qXNafTxZzI1ML7JMCWjtcMpxvyhqlBTGVeH/o11moEMKHm9OOCXlyyipnSGE1NLLSL/tosaqvFMdJkknmqomoqQGwe8t+i2ZC16JiVEj1HWK/Q==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796232544; c=relaxed/relaxed;
	bh=lsVKtDFZannwhc2B1CVuZYONrJqjbU+FEZzIXzCCJAU=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=QFyGY+/KWL52FXKO9gVK3MhW1TBwzqU0UCXjsyhjB91O2QD7n802Vby5mAiMDunyfbK90N9JLQ4WGisv1a0AE//6VN4+B/NwYJdZoBoZ2UQjafnny+oEMWynuhvkzugWp1oyRi9CxulEJNV1UfAK6jG7ufgRzewP6JqPGNucoo38TlzG1Ur52cFLHPaxRDds8lFBSgMN9ZlP0QPo1IhXC20G6hocMjJoLKF2JMNeHbu0JcL+8uApEXEDHiEdENj1F96ZKyc4DOeENxQMRik8s4352s1JUYevtog2wiNwn1H5YYPc5AXwGtqaxtTgsuGANnCh9DrBVpxInQjZQY3R9g==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdLl5HTA; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=devnull+davemarq.linux.ibm.com@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdLl5HTA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=devnull+davemarq.linux.ibm.com@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfl9W3VDYz3bpG
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 04:29:03 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 71C474508B;
	Wed,  2 Dec 2026 17:29:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796232541;
	b=HP/3GXKFCQkR/jqRmapQLwL5kK1H5uYjSqTGiklcQqVjSui7k7gAJPJVoK9C8KggnN3Z
	 83W0lYM49GQl9j6MPkH3nFP0tkP3bkgKBohSnjkICsNaagc3cVNmQSfLxw0ehSdogSmaA
	 NHO7pV1fTeuV4CUKrfvS1yBU7P+Vop0OiZInBJIx3G+aVb4wutDfxpX+f78zeXE31fmy+
	 vMZUzj/gowmnKzpZewE85iNYCwnVRe9Uvum2pfVK2agxui6fq7jmQ7xTbOqLi8Z+Pzal3
	 ju2tLZ6Wzo85BXVETS7fUYqm1cmymm0NVF+hfD4Gmisy7a/aZlDVgoSaZ7AvjDVaucw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796232541;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lsVKtDFZannwhc2B1CVuZYONrJqjbU+FEZzIXzCCJAU=;
	b=wL7AATtqNCTucjZyfijGNeOS6ivsZtGgyM3ok0/AGpWB6eq5VXKNJvR44KS78+k8Ul8H
	 EwnC/U25Ava1DDYoNnW4L1C5wyPtHIyBYHIjAT0lzp/HbNhUDY+BVJc14ML2AnKKpGvJ2
	 aREsVbE6fKQQOImo03TafgGlzS5cOcmTYzEsExKAjvZbrGyP2y3SbxVGqyfu+b2E0H+Jl
	 YSvD89iO27UfEsxHryq02jms2yYxq93DSzPGvs+aaJqV6qwCxPNIB+XjEKqph2D7KQJKp
	 rLkVICUvfmsCuT/5kYMGDNuqBwNxoIzalpbFHCgXJlNEaZXtKus+L4uJx3mK8PkIkpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2AF0C1F00897;
	Wed,  2 Dec 2026 17:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796232541;
	bh=lsVKtDFZannwhc2B1CVuZYONrJqjbU+FEZzIXzCCJAU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FdLl5HTA1DbdYJc5rvY01OzCTbT0nueShdy3wd6OsSDa9FSbeMHmXwij69sL/6VVG
	 7kJtnQwfDkyWb9wlXYWLLD2Dl9GnQ0zMTIUM6Uq03XiMDrjbTNItIkefEU4qJ0iaOj
	 jN7Nz/qRRu9XTtfksMhQWmBMmpywwihuiCwwP2VvAFBDfaL142VazWO2oZMIB2Tlpl
	 H8tW7ZSHy8e5cBN4Y+u6pix/J+mDhiJ1x5IagwnMrY6KEz6YT5Yfp2tpbK2RRgf1u1
	 mNDMg9lmAZnHGIZt/vDFN9ft3nS3Ce6lvswLVkerP23NuIKB21iiLZUBFWTgrhcp5K
	 3HJXO0xBt8o6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD2924F557;
	Wed,  2 Dec 2026 17:28:58 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Wed, 02 Dec 2026 11:28:56 -0600
Subject: [PATCH v21 02/13] scsi: ibmvfc: fix potential clobbering of rc
 after failed irq setup
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-ibmvfc-fpin-support-v21-2-f678de2c7bb4@linux.ibm.com>
References: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
In-Reply-To: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Tyrel Datwyler <tyreld@linux.ibm.com>, 
 Brian King <brking@linux.vnet.ibm.com>, Brian King <brking@linux.ibm.com>
Cc: linux-scsi@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, Dave Marquardt <davemarq@linux.ibm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796232537; l=1441;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=Z6uTUVF99114KIaBIL+OEPQ5ARZyj3zkeJEc6NfZxW4=;
 b=f9QdK05azTUTrBVm8l/oMW8yEZGPP85qU5ZFl5FtOD+6/G4cxEMiJd6G9R+oicW3lPXII0FNH
 eBdNy3zqL7wBDSVjGuqSRKtvN2jx1rlJOGYXMfuYn15x5NZKEVo0J2T
X-Developer-Key: i=davemarq@linux.ibm.com; a=ed25519;
 pk=vy0/nfobrje6EqZxuyw6a3ZstytG8WK2vf5Y3xtGrEg=
X-Endpoint-Received: by B4 Relay for davemarq@linux.ibm.com/20260216 with
 auth_id=689
X-Original-From: Dave Marquardt <davemarq@linux.ibm.com>
Reply-To: davemarq@linux.ibm.com
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tyrel Datwyler <tyreld@linux.ibm.com>

Fix a variable-shadowing bug in ibmvfc_register_channel() where the
irq_failed cleanup loop reused rc for the H_FREE_SUB_CRQ hcall result,
clobbering the error code returned to the caller.

Introduce hcall_rc for the cleanup loop instead.

Fixes: 0217a272fe13 ("scsi: ibmvfc: Store return code of H_FREE_SUB_CRQ during cleanup")
Signed-off-by: Dave Marquardt <davemarq@linux.ibm.com>
Signed-off-by: Tyrel Datwyler <tyreld@linux.ibm.com>
---
 drivers/scsi/ibmvscsi/ibmvfc-core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/ibmvscsi/ibmvfc-core.c b/drivers/scsi/ibmvscsi/ibmvfc-core.c
index 7818838669ae..145d559041f1 100644
--- a/drivers/scsi/ibmvscsi/ibmvfc-core.c
+++ b/drivers/scsi/ibmvscsi/ibmvfc-core.c
@@ -6391,6 +6391,7 @@ static int ibmvfc_register_channel(struct ibmvfc_host *vhost,
 	struct vio_dev *vdev = to_vio_dev(dev);
 	struct ibmvfc_queue *scrq = &channels->scrqs[index];
 	int rc = -ENOMEM;
+	int hcall_rc;
 
 	ENTER;
 
@@ -6446,8 +6447,8 @@ static int ibmvfc_register_channel(struct ibmvfc_host *vhost,
 
 irq_failed:
 	do {
-		rc = plpar_hcall_norets(H_FREE_SUB_CRQ, vdev->unit_address, scrq->cookie);
-	} while (rc == H_BUSY || H_IS_LONG_BUSY(rc));
+		hcall_rc = plpar_hcall_norets(H_FREE_SUB_CRQ, vdev->unit_address, scrq->cookie);
+	} while (hcall_rc == H_BUSY || H_IS_LONG_BUSY(hcall_rc));
 reg_failed:
 	LEAVE;
 	return rc;

-- 
2.56.1



