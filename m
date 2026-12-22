Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1A7606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 23:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=RLfvrHKC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv9h62mppz3cD1;
	Wed, 23 Dec 2026 10:05:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::629"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797980710;
	cv=none; b=Bw4g1Rexu1VoxxQgYJH14UxgLg18ARNrt4dP9RRHMYzg0g5SkNn+e4b375hnG1pL9acWpBBEAQsBw4bMACZn0cWmUNXaL78WmqgiWaF/edn757zzacRgtSQaRSR8qwGLM6kju4HtDY7AzemrQp6fVygk9KHcXkUNr5ToH0BLEJKuD3HCWnC8hZb8nGXUsr3Rq9otAez7SoIEIBOaHMcEbeTaT3DQUd+Ltm5GK1gK4TYOEs1X9cXAjlGaPKtG+PP8YN8cakK1JM3+69gsNasXWA9tHa1y6/5d9pPFLZr11y8jSCr2ZLxLo/dmLcGSY6QsR+PwQ2Aq1JkVOllgC9Dl4g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797980710; c=relaxed/relaxed;
	bh=xPKNfDs4aKeXFKNkQf6Brlrene2sFnO8oyb+tu795d4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=f/1SFWEldYC0QsiJ6/2ep4f0kE4/rb2p+xe/044XqxcJqTRoTzt8l64Cqxs+RfWsvLUFbxlk2m73+UEO7M04F5DiT6FUIznOm0he8Zy/EucOe8NCVNjCd4xgGlP1fVpt1v5ucA+4FUffZ2FrBVdEQiEdyYCzMF96famPpnRH1iteiHMGgk6QsWt3+rWlGYEV1XHUEORoROBRe16wZz+D6gD8NHpM20eTu9D9ekQLbHsxiuoCHkjEFi+u4THI7ZGUDxhMH4+XDC1J/dcbgamcrTyFfDyrV/VnZnibQgVr85l8z9oO2yenbTznTNu5jBTJHVEN5/2vcYiQXqaNMlLMYw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=RLfvrHKC; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=RLfvrHKC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com [IPv6:2607:f8b0:4864:20::629])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv9h52Bf4z3cCt
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 10:05:09 +1100 (AEDT)
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f402a5e13bso8351145ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 15:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797980707; x=1798585507; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xPKNfDs4aKeXFKNkQf6Brlrene2sFnO8oyb+tu795d4=;
        b=RLfvrHKCf/1ICXZLaFuozZ4e860pd54wzWF4t22EYR8gdBJgJSreJRJ5lgr5vUKFIN
         527Co10S1SporETH27nA+JF98RxR7ILYD172dNcvomeVwLK1hi1c/ouY5/SAQfvcZH2i
         wyGEwEeVvYs0WTXG4duT3Hg7YS1ZJU+PnQixte55i967qUaEwUxoGMxx0HFv6KhrJFxh
         DG5V6vKRjgVe9B/EUgcR55Vlrl0zo+Wbpxub3st3n6DXNoG21m4NTSjVnuRRB7PwroM4
         bdwQoev3gcb+mvOq6KEr6W54QllMyCKOtDWDaMKTr9yE4UgER3tWqgEwWa88maZJcjAV
         CpIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980707; x=1798585507;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xPKNfDs4aKeXFKNkQf6Brlrene2sFnO8oyb+tu795d4=;
        b=yoounaMitIvpF7aER0EN7/bGe5QvoC+zXY/2yzg/xiQ7NF9nCtkFgiwuLaPTGpCIqR
         3C21d1Ev3jPkiDfHHTO3/gRwhozV6wWOEJt0554CpcNSvPWpH9kasRzflLwoD3cqlB57
         Z6NSiqLaBFhYqkcV35yqKeR8LUdwhXtQaeo0mjywIV2nwinp7LaNeAUu8ZNdYGCSgVgH
         kddBIzBmaTI9ulQSNDV2MuDl0iLemDGiAMGToJ1XMCC89x3JszC7C0hfFh5I7rxrr+St
         zvx8bM2koF/LDsrJccIwP4/0oTd0r1j27u3si8ru4lI4Zc1JdhXrt88SAl7RDXl9UAba
         qFkw==
X-Gm-Message-State: AB4q+uGlusOYQNMrTx/+PDljxRalrq9ic4+gwe9nqIvKiM5E20uOR8rB
	Qzqn8t7QGdWtVcDeBPxUGTZonnm1p7NYKOSvrQfBFU/CML2RRjNsfD5/k61SbwSw415h08DbfDB
	g7ypazm2E+A==
X-Gm-Gg: AZFdTZck2ADRSROR3H7HiZAE8dgQ70deMSilz9YfOEJir4lc8nfkG7+R3ji34UFfHmC
	rqf3ZpzZk8z0OaN1V/NjYHhrwolmODUz89D1tgWexHH591vflRV6pSZcYppdv0onGdnTbocpNzx
	BFHptKxS/eDryNLFfwlUbfkeRSy3h5+a/URzgegmC/KbYXcOEp/XzwiXAogb9Ppmq5AGggl62qy
	r5kMSlH92pKYB1gq1iJDDgyYQffcrH44SrgfPvAcchNscGXcwnrtZShnI5BSCTGfkU35wek/51G
	Q1NPlCQWRK+GysY9Tw4e3K2VSyp8tMThmXqPcNrvEl9VhzoOz9OgAHORt9XFgrvbwE7YXuWy/fL
	NVqNPLf9dFYrEytR6vt5DGhf+lLw1blrsQwBWL9l1uy9NjUq4AfvxRyvY2KPo5xB5J3Qygla2tA
	H5v7yv8No5p76piP0cPxynqz7Zyjb83JY+kDLil175pVu/qfC/z7/RuiPTODmSYMOBXXI4DH3/r
	1ZAmBJtpwIvpZNNsEAv5nhsF62DLMePQCD9EeIfkAm3eAqNTrNgJbUGQXZYyYn6NeU67BlczWNl
	xZFAZZ+q2mKKyxH35DMrCCXjumGa79eFd/tOxqQlq652cl4np425h0r2bAEh7LHho3IkNOrNbWT
	vpcJzfpDGhYrl72dZoqjgTCg7ZQL2AJ4g3MaUhfdjCSK+NhmAqkWHmVIz7Ogi0LB+CJLyEfBuih
	epaqXtrmHmE/0bqGo=
X-Received: by 2002:a17:902:e5c4:b0:2f0:39c6:8ec8 with SMTP id d9443c01a7336-2f771d4aa5amr33411395ad.2.1797980707148;
        Tue, 22 Dec 2026 15:05:07 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm79063215ad.19.2026.12.22.15.05.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 15:05:06 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Laurent Dufour <ldufour@linux.ibm.com>,
	Nathan Lynch <nathanl@linux.ibm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 2/6] powerpc/swsusp: Restore PID on resume under radix
Date: Wed, 23 Dec 2026 10:04:41 +1100
Message-ID: <20261222230445.35663-3-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222230445.35663-1-8@tle.id.au>
References: <20261222230445.35663-1-8@tle.id.au>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The copy-back in swsusp_arch_resume() runs in the context of the task
that loaded the image, in the kernel that loaded it. Under radix
nothing afterwards sets PID for the task that resumes. Printing both
in do_after_copyback(), in a QEMU pseries guest, gave this in 8
resumes out of 8 (4 with TCG, 4 with KVM):

  PID register 1, current mm context id 6, task init/1

The kernel puts PID right at the next switch to a different mm. Until
then every access to user memory, by the task or by the kernel on its
behalf, goes through the wrong PID. With this patch left out of the
series, init was killed with SIGSEGV on its way out of the write()
that started the hibernation, in 8 resumes of 10 under KVM HV on a
POWER9, and in none of 10 under TCG:

  PM: hibernation: hibernation exit
  Kernel panic - not syncing: Attempted to kill init! exitcode=0x0000000b
  [...] get_signal+0xa18/0xb70
  [...] do_signal+0x78/0x3f0
  [...] exit_to_user_mode_loop+0xbc/0x8f0
  [...] syscall_exit_prepare+0x20c/0x500
  [...] system_call_vectored_common+0x168/0x2ec
  ---- interrupt: 3000 at 0x100e0178

Call radix__switch_mmu_context() for the current mm. It is done in
do_after_copyback(), which is the first C code to run in the resumed
kernel, and not next to the 32-bit switch_mmu_context() call in
restore_processor_state(), which runs later.
Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kernel/swsusp_64.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/kernel/swsusp_64.c b/arch/powerpc/kernel/swsusp_64.c
index 6cbeea748d3b..160005f13718 100644
--- a/arch/powerpc/kernel/swsusp_64.c
+++ b/arch/powerpc/kernel/swsusp_64.c
@@ -9,6 +9,7 @@
 #include <linux/irq.h>
 #include <linux/sched.h>
 #include <linux/interrupt.h>
+#include <linux/mmu_context.h>
 #include <linux/nmi.h>
 #include <asm/mmu.h>
 #include <asm/tlbflush.h>
@@ -19,10 +20,16 @@ void do_after_copyback(void)
 {
 #ifdef CONFIG_PPC_BOOK3S_64
 	/* Drop the translations of the kernel that loaded the image */
-	if (radix_enabled())
+	if (radix_enabled()) {
+		/*
+		 * PID still has the value of the task that loaded the image,
+		 * in the kernel that loaded it.
+		 */
+		radix__switch_mmu_context(NULL, current->active_mm);
 		tlbiel_all();
-	else
+	} else {
 		slb_flush_and_restore_bolted();
+	}
 #endif
 	iommu_restore();
 	touch_softlockup_watchdog();
-- 
2.56.1


