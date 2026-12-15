Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC58606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 19:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOCVLBxh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpn9s0FxJz3c4P;
	Wed, 16 Dec 2026 06:27:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797353992;
	cv=none; b=KhbOdW3tRIHZkCaTM0jJr8xmA2rI5XOuvy9pDH8QbhL4+q2mHBwsxlwjFEXd/O2mnRRqwogEv9vpCBGxVVEdPlqmlpJOETOUb5//xmObxP7FQAekVsi/GGS6Zr9gl3qZQStUCeET6yn28bE6LbLJsWq1jbDyoedDwchSPPuUa6I0enNfmx6M6EHscHeIHXmGxnp+6IPex9uqdvXyNwSyTxo9W4ZI82nxpf2bnxKsPhRECdBs5djMZlpfM38hcVyl8XVuTI/ln3LMJwQfzECkec4XXrGVPPv1WCYYWn0Skg63h/dqvDD26pYPk2BHbNTtpkAx+1b1h88mwrajiBr/0A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797353992; c=relaxed/relaxed;
	bh=JX7DXv5jEXR6MHIowBMImRbrbMCdEQT7T86zHInxoOw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=DsBvzQpXRValdjz9iNvduVjNxkCsaY7/wukUKUAVSBm817/1c1kweZusvBsM/ED1ExWNHNEMG7NFzTueIOtcUYdQCF4QiDCz0nOyvtL9u2llNV58pzJOejY35JJw2o0mg7O9K+Jt63ATNG+QG7erpNy/PgC0q0DNvpRDVrzfrNJ+fqgAbsUZiYgZ3Bay8LpsWWECCORmz8bhOm/pDX1Tti43qwaKweVG5STFyTOAcA1Dzi54wmys/f3hUVtSE+FtMjdg2m5/ZxN5z1v8CUJhrRzg+o5P45ozhy/766ymC3rL0dBxrqwG3pWWgQQFzL1ik0B5fFf6C7jb+dNOzdx0SQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOCVLBxh; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132e; helo=mail-dy1-x132e.google.com; envelope-from=bestswngs@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOCVLBxh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132e; helo=mail-dy1-x132e.google.com; envelope-from=bestswngs@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132e.google.com (mail-dy1-x132e.google.com [IPv6:2607:f8b0:4864:20::132e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpjvp4psBz3c01
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 03:59:50 +1100 (AEDT)
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-389abda70cbso1588558eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 08:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353987; x=1797958787; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JX7DXv5jEXR6MHIowBMImRbrbMCdEQT7T86zHInxoOw=;
        b=KOCVLBxhJii7fJPHMk9/7upRgwwA3twO1Im3Me82jnL+0hDffzRowLG6041kG0OFO/
         wMhMSQXYeLiTs/8mAmFOP0/uHutu7zJlRgS5iamNjRMEKXilolo1+qxQYfhp0PymAgpz
         eEhl+3Q2hePRGiji09WUIMgF07nTGHdKW0yP/Z9+QkV0ZlBmgkTbCz8VKuHL1SBMZuxK
         BPjH8RSZ0fKK5SK5ELKHLqIT6vI9Y3u5tUQFUXVao/4WKgXj1C24Vn5ZaInnhpIfyzXD
         jLjZzT2caVDpcN0wAbFeIYtilUOzIM7Fm5P92vgsxgZM6h+Hp4BVnlbV09Nm1tNBQLzn
         iYRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353987; x=1797958787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JX7DXv5jEXR6MHIowBMImRbrbMCdEQT7T86zHInxoOw=;
        b=vbid7Gd6vmqPD2IBRFGlGdIm55DlqOXaW4ySZA5ruYUhfvTTimAN/uJl+JSJM3v/dG
         uzxpsTc5mKjEDt9mZxZnWAbuWFp6A/r8WJQYByP8McJhHNqbgSewyAsIi2dlJkMKGnnb
         SSsxkQgA6tgXc8Is6YVrL3z7XVHQbVxDafzQ+QXlLElplpXFCbGR02vsZVYdziAVCQwF
         6RtqpbHABiV8QOt93zsJ/THLWyAT0VnzCwu8CGoRL8UX37glj3bASb35A8gnm/PflAf8
         kMB6JoI8R5w3GOYvF1daZMI7E/MbRbO6trSxB+/wQyjgLRqX6+ASUJioBlP8DRVjc3br
         miBA==
X-Gm-Message-State: AB4q+uE2ifnkG7oLZ2YjnWwN0o8pBxiLbb3Ge0+T3TLHILUrxQOQKOzf
	Tf+V0CopKsRTTY1HL9YFdM054b+1YFinTQz0ft2Fjgq3DlwyMDBtbkBn
X-Gm-Gg: AZFdTZfrOQ24ITdoLbllOAdC3qEIDp3oICJimGoCg53GSy+ue3LXWc7Mkop90XLuQZ1
	i4cf88KtRyEjNfFtEVfh9wwKULRdw8IRQqi7X/CJ204rBjtmTh33VnYwASofdmxL13z0T10zQuV
	mm8CQS3HsRdd9br7q0ldmYt/vz+l64Pmtv+jvwYhxMzrXxMRaGvhQsqS5y9zfM3Q3GZkDhbIeFH
	9aJP/DWyXYr5WT1U2FgNPE/q6bPdxCFYVVk+vxawZx3N3SvzQV7pikSs2Pg1snSzsaS5GyaUlT+
	BhAWVVKLRx1dkVfEY3Dk7upDpcoxb6GTcr6QX6MmrBhy65dME6mo2d5gBscT8fBNpWDxT6O2fdy
	hSzpL6kYFb8/j36z6ECEA4whpSy2VB2dw4yxYI380z/t6inGUwv4qGKC/79wBgrgotbwlq1B2Xf
	thNnfPj2WVi2R7J565JlhIQ8ur/PhJgG2vJvaHNwmXVxbb0m/qKDckGSHjQhWB/o+nREyAhYYmE
	IfM1fpBVbTjcCBWb04443OpctxGaGqC0WTooeBFTKzBktq8HiP3naLhq8fBLLl4mwyrbKPa8Q7M
	OG7OulgRtPs5KyshpPJIjMhszS0o3yCUBPhIIvDoZLOxVHr5ZJnJ1lFQTeKzWfxfc0BDKVQhZg3
	coCoaHg0cYqoQ+t1cp8qCl/U=
X-Received: by 2002:a05:7300:8c14:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a40a8cd38mr3312736eec.6.1797353986181;
        Tue, 15 Dec 2026 08:59:46 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm6028412eec.1.2026.12.15.08.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:59:45 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	Alexander Graf <agraf@suse.de>,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	co+4b8e7267f77ad4b4@bugs.sh,
	stable@vger.kernel.org
Subject: [PATCH] KVM: PPC: Book3S PR: Fix off-by-one SLB index bounds checks
Date: Tue, 15 Dec 2026 08:57:32 -0800
Message-ID: <20261215165729.2509040-4-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kvmppc_core_vcpu_create_pr() sets vcpu->arch.slb_nr to 64 while
vcpu->arch.slb[] has 64 entries, but kvmppc_mmu_book3s_64_slbmte(),
kvmppc_mmu_book3s_64_slbmfee(), and kvmppc_mmu_book3s_64_slbmfev() check
slb_nr with '>' instead of '>='.

With slb_nr == 64, vcpu->arch.slb[64] indexes one element past slb[],
overlapping slb_max, slb_nr, and the start of vcpu->arch.mmu in struct
kvm_vcpu_arch. A supervisor-mode guest executing slbmfee or slbmfev with
RB = 64 reads the host mmu.slbmfee or mmu.slbmfev function pointer into
a guest GPR, while guest slbmte or KVM_SET_SREGS with index 64
overwrites those fields.

Reject slb_nr >= vcpu->arch.slb_nr in all three helpers.

This change was developed with assistance from an LLM.

Fixes: e71b2a39afff ("Add book3s_64 guest MMU")
Reported-by: <co+4b8e7267f77ad4b4@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Cc: stable@vger.kernel.org
---
 arch/powerpc/kvm/book3s_64_mmu.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/kvm/book3s_64_mmu.c b/arch/powerpc/kvm/book3s_64_mmu.c
index 61290282fd9e..b897064a0cb4 100644
--- a/arch/powerpc/kvm/book3s_64_mmu.c
+++ b/arch/powerpc/kvm/book3s_64_mmu.c
@@ -372,7 +372,7 @@ static void kvmppc_mmu_book3s_64_slbmte(struct kvm_vcpu *vcpu, u64 rs, u64 rb)
 	esid_1t = GET_ESID_1T(rb);
 	slb_nr = rb & 0xfff;
 
-	if (slb_nr > vcpu->arch.slb_nr)
+	if (slb_nr >= vcpu->arch.slb_nr)
 		return;
 
 	slbe = &vcpu->arch.slb[slb_nr];
@@ -426,7 +426,7 @@ static u64 kvmppc_mmu_book3s_64_slbmfee(struct kvm_vcpu *vcpu, u64 slb_nr)
 {
 	struct kvmppc_slb *slbe;
 
-	if (slb_nr > vcpu->arch.slb_nr)
+	if (slb_nr >= vcpu->arch.slb_nr)
 		return 0;
 
 	slbe = &vcpu->arch.slb[slb_nr];
@@ -438,7 +438,7 @@ static u64 kvmppc_mmu_book3s_64_slbmfev(struct kvm_vcpu *vcpu, u64 slb_nr)
 {
 	struct kvmppc_slb *slbe;
 
-	if (slb_nr > vcpu->arch.slb_nr)
+	if (slb_nr >= vcpu->arch.slb_nr)
 		return 0;
 
 	slbe = &vcpu->arch.slb[slb_nr];

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1


