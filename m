Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF493606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 21:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1zEuH62
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlmW03dylz2xjP;
	Fri, 11 Dec 2026 08:46:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796939196;
	cv=none; b=SDFGnL3RmiWzdTihr7ZivIDBiGeNop60ZV/yCsb15ecjPNtsSJFF/ofRN1XeGT+9vRpvMAfgFKbbGbAB6MVQlEypHRpuXVSW68rX13Ze/lZHdDZNMf58lZR2yCpPgXdGYGwtHCXEH0d+h1C4jLmPOY/6a8i8fJWNaD7527rJJ380EKuo6daD/xUT+cy0S3QGiz6ZegcdL3+enZY+X9EAvNOkVvYlmBxwqMDs05VOXEsGrDS6GbrfzRaG//yZ0tdyK0er/Zj/VdPTg9MIrkbXrz27oIIPpyM5pOmWx+R+0pBdcXZ1jln+vD9v0zYRvSLi8Y8RKj1d6EAq3Scc9/bAxA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796939196; c=relaxed/relaxed;
	bh=/HXw4ulMnCgnpplX/AywNZZL0oHQdNi9pEFipLmrI1E=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=nphmdOyuKn6UdoI3m+e3WwedBRXRWno8ZP9mlKe75V6puofxyPYua5fVp61Y9lqkhyFO7feOinndqKNltCKXP+D9Jsh2g6NP0YKAl8z5k076LfuCMoEdHfd289cu+3g/sFRFmXl/pwmFTduVwiU0fV82j7Yka5BQdmdxaXBFxe/qB4eIaXBPdZUxXEQCCzV9k9LtruHqO/H8EGgy/aUaMpqWlsWLDh+mJpes360p5EsdoS0y/v5jH6Sn52i5TTRlLs7zhAWVhFvjv7b2EZltzvWFo8kAcHjW0MlyEcM7WdmsY8s8aEKqT80R+caGjQTJ+ydWSU8p/TzOkaFpEUv9YQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1zEuH62; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1zEuH62;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlmVz4c9Hz2xjN
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 08:46:35 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EC386443DF;
	Thu, 10 Dec 2026 21:46:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 133B81F0092B;
	Thu, 10 Dec 2026 21:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796939193;
	bh=/HXw4ulMnCgnpplX/AywNZZL0oHQdNi9pEFipLmrI1E=;
	h=From:To:Cc:Subject:Date;
	b=D1zEuH62zv+LLaB4HQQ22juCjJ1tJesTRoIeM/xhbSPfz70pjmuZMH0EouzVjVvFQ
	 6fSMx4mXMjHJQTQUV/WNI71gE0lAN52EaW3qqXHVJKyVi4BTw6B4bcYgx7mSk9SfpY
	 pT6fcJeAklhGff22Un0Eg3nsNsj53QbPtM5kUFhawk+2+H4Q5QJfwPAqHHT+7fV6cU
	 nlfT9WhU6VmXqIkaWKo7cbV15ML6zvzTBuzwt0jN2o0KJ1lExLqk8TA5eSCqwduIfX
	 qWDp+htn/RAWBI5WELFRouLda0ckotHeFs3sQ0JLK5CHyTO/qAKphhvqdGK09e4Eea
	 R6sF0RF5I/c8A==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Nicolas Schier <nsc@kernel.org>,
	Thomas Huth <thuth@redhat.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Helge Deller <deller@gmx.de>,
	Arnd Bergmann <arnd@arndb.de>,
	Masahiro Yamada <yamada.masahiro@socionext.com>
Cc: linuxppc-dev@lists.ozlabs.org,
	Thorsten Blum <blum@kernel.org>,
	Andrew Delgadillo <adelg@google.com>
Subject: [PATCH] powerpc/boot: Avoid creating arch/powerpc/boot/arch and subdirs
Date: Thu, 10 Dec 2026 22:46:22 +0100
Message-ID: <20261210214621.85392-2-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2454; i=blum@kernel.org; h=from:subject; bh=Z0rKb8nuUtnDMrITO9h7UrBLGQf9frzrj99IwPg1bSI=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNnSsmuZ41uOluw633Vukt/kzvRNFysvb/y5/p/pN4a/e wItAvKSOkpZGMS4GGTFFFkezPoxw7e0pnKTScROmDmsTCBDGLg4BWAizZ2MDIsdctzuOYvar/M1 VvrXEysxQSR1gvTXC45XtqyJ35nhqc7IsL48fZqvzk5116m+zg6x1cUTPLc01V97XGdybmbvsu0 arAA=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The boot Makefile includes $(obj)/ in its always-y entries. Kbuild adds
the prefix again, creating an empty arch/powerpc/boot/arch/powerpc/boot
directory.

Use paths relative to $(obj) in always-y so Kbuild adds the prefix once.
In wrapperbits, reuse hostprogs for the host tools and prefix both lists
with $(obj)/. Prefix the always-y entries in extra-installed with
$(DESTDIR)$(WRAPPER_OBJDIR)/.

Fixes: 8a78756eb545 ("kbuild: create object directories simpler and faster")
Reported-by: Andrew Delgadillo <adelg@google.com>
Closes: https://lore.kernel.org/r/20210124223012.63762-1-adelg@google.com
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
Andrew Delgadillo previously reported that mrproper doesn't clean up the
directory and proposed removing it via clean-files [1]. This patch
prevents the directory from being created, so [1] can be marked as
superseded if this one is applied.

[1] https://lore.kernel.org/r/20210124223012.63762-1-adelg@google.com

 arch/powerpc/boot/Makefile | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/boot/Makefile b/arch/powerpc/boot/Makefile
index 7ee0fa2d3371..985ad459ee54 100644
--- a/arch/powerpc/boot/Makefile
+++ b/arch/powerpc/boot/Makefile
@@ -243,13 +243,13 @@ $(obj)/wrapper.a: $(obj-wlib) FORCE
 hostprogs	:= addnote hack-coff mktree
 
 targets		+= $(patsubst $(obj)/%,%,$(obj-boot) wrapper.a) zImage.lds
-always-y	:= $(obj)/wrapper.a $(obj-plat) $(obj)/empty.o \
-		   $(obj)/zImage.lds $(obj)/zImage.coff.lds $(obj)/zImage.ps3.lds
+always-y	:= wrapper.a $(patsubst $(obj)/%,%,$(obj-plat)) empty.o \
+			zImage.lds zImage.coff.lds zImage.ps3.lds
 
 dtstree		:= $(src)/dts
 
 wrapper		:= $(src)/wrapper
-wrapperbits	:= $(always-y) $(addprefix $(obj)/,addnote hack-coff mktree) \
+wrapperbits	:= $(addprefix $(obj)/,$(always-y) $(hostprogs)) \
 			$(wrapper) FORCE
 
 #############
@@ -456,7 +456,7 @@ WRAPPER_DTSDIR := /usr/lib/kernel-wrapper/dts
 WRAPPER_BINDIR := /usr/sbin
 INSTALL := install
 
-extra-installed		:= $(patsubst $(obj)/%, $(DESTDIR)$(WRAPPER_OBJDIR)/%, $(always-y))
+extra-installed		:= $(addprefix $(DESTDIR)$(WRAPPER_OBJDIR)/, $(always-y))
 hostprogs-installed	:= $(patsubst %, $(DESTDIR)$(WRAPPER_BINDIR)/%, $(hostprogs))
 wrapper-installed	:= $(DESTDIR)$(WRAPPER_BINDIR)/wrapper
 dts-installed		:= $(patsubst $(dtstree)/%, $(DESTDIR)$(WRAPPER_DTSDIR)/%, $(wildcard $(dtstree)/*.dts))

