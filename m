Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5753606A691
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 22:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gW3arsau
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjxfD208Fz2y71;
	Tue, 08 Dec 2026 09:31:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::445"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796682692;
	cv=none; b=IOUoYy6tcpYyB+pyE9/GMRJLo+GuBoG461C7oqWfQWzxdF6NISq1fnyy/pqipjf7tFIE2Eyjxf7nw9wim5d+5EGpIV8ItgzZ0PRMX7dj7AQ4aE5t0OD3PH6MDp6MosxpkJy1zPuIbPHavqL4GLBdQOCnNX1WHPlPNI3LMeCecWa5PxhOqSWq4QUNI7CDpxQ5E0xHo9KOR2wbgkRDPlkej4NaykOjnmm4FBU6DZuAfEpOBtgLBgUCYdqNC/+qZuJGlIC8sdUeCuFwF2Ax4XpSCL9TV4J24ANNvhOo/C6Ul5LvhBjyY+es3FToyaPNLkPxtEZ0RbltCbJBOKxPh8XxtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796682692; c=relaxed/relaxed;
	bh=h1dMrqNbl9jJ5gRk3u/E8Mpw9YnwIVJabRE0e1izRjI=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=BWsyl358mErCEzIlHaBaCGxECYoA26BKjetHpJExzzCtbIWj7dYRw5BRZL6+6ENX7VhwVMHGRLzkU4mngW7KWUXASVa8dy96LJ3pd1vrerPGY3OpBiBci6MZRK7ZTODcMgXyJLR/V6fin5G0PZpwJcTJKe0KN0gQOIh4dUwMn9O1K7PQ9JIeg6bVoo0uxxYeg41S0x/fC4g4ZAEvP8pBDdVMu/4hw1TJcTdAtRsvVIpcCgldKKvJYcDBfh+yHEEAMRWsV2kL2x5DC2sr2JM1r/sSYBLwKBulRkf98DiTXHrCQcprby6BFE5iVI/XTp8asqi2F2A87iuPkKcod0zafQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gW3arsau; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::445; helo=mail-pf1-x445.google.com; envelope-from=3vzmxawykdoiwierngksskpi.gsqpmrybttg-hizpmwxw.sdpefw.svk@flex--seanjc.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gW3arsau;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--seanjc.bounces.google.com (client-ip=2607:f8b0:4864:20::445; helo=mail-pf1-x445.google.com; envelope-from=3vzmxawykdoiwierngksskpi.gsqpmrybttg-hizpmwxw.sdpefw.svk@flex--seanjc.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x445.google.com (mail-pf1-x445.google.com [IPv6:2607:f8b0:4864:20::445])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjxfB6qPyz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 09:31:30 +1100 (AEDT)
Received: by mail-pf1-x445.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso226514b3a.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 14:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796682688; x=1797287488; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h1dMrqNbl9jJ5gRk3u/E8Mpw9YnwIVJabRE0e1izRjI=;
        b=gW3arsauLiPAJHOgImWxvqNrX9nYLbqEADSkYej1YHmOHSbI7S1CnQ3/veUQhNzJBe
         v/1dE/Xec73PH1OGPI/EEbi9PAA4PT9lHN08lCr6Wl5cSfPieOkrYOVK1JaF5zpmVO/S
         xdVnky+P8baTdI5jmKfA3/PHPTTCDI14GhYTm0NY5bgOvTloWWx5oXTnow0CXqbJLT/v
         246EySqP39tWyn6XvxE1uJoI6g77LrgjXU+wg9YEuhfunisz8qJjYArMLhych4xBLNzs
         VU5qwPhJ6ss6y/66IvqVnMg9gB8UEyQdK25anbKPZ9navqsVYa3qFCLAlNQZv/AHdRc4
         xWmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682688; x=1797287488;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h1dMrqNbl9jJ5gRk3u/E8Mpw9YnwIVJabRE0e1izRjI=;
        b=P0pShAe0X4iCkgWU4DC1WKxQH5Rho6+lrCqTQSSxakQhjqWpQwY7POmfybt8z/snAr
         WBkwP2xWsfCOn13p45xldi3ahMWqObTrXb1gCAB+uzkOqoWPt+6z147QCbx8CKHOFtEy
         C1b8MpQPasZiNkVuW5Hsi9yRUafUJtdluwJ6zM66LwpMwLwuNOuc4T+XV7mgbKmhDEIQ
         43Y0R3L0kLjqE0hysoWjjPMcbdxHz1GZk+wCXteo0anmm0yPd5j4QDQkcQ1SDGqGVwZE
         +QEvOxzsvnCzgHjHfhTt51cu4MF8EuxP6QD07xlX4LvYI4uHd8lwCvSJyiQBaZPwVnin
         uAmQ==
X-Forwarded-Encrypted: i=1; AL+hErFc0mVd2iCuESb7mRluaBSYsbJI1JXdIw4dJMjfGGcVbQdejpgUM5QqqBZjDwXHpjerbF3+LW2WXg31/SE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFrUlNS5UvYyIu8jaekU9pxNOInQoHHUW3/lDs6tqS5PfzY2Zyj
	+58kBNWwHzR9g/I+YMysgROe3RXiFhFheudrMv45VxaQWHrBm++WejWlYYUVbUxNgeMYV4Y4xLz
	E9Ds0jQ==
X-Received: from pjbsw7.prod.google.com ([2002:a17:90b:2c87:b0:3ab:1bc3:c7e6])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2691:b0:3b1:bd6d:fcc2
 with SMTP id 98e67ed59e1d1-3b84bd8c32dmr487893a91.40.1796682687796; Mon, 07
 Dec 2026 14:31:27 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:55 -0800
In-Reply-To: <20261030212112.2598640-1-seanjc@google.com>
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
Mime-Version: 1.0
References: <20261030212112.2598640-1-seanjc@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668134346.59863.17112697910076118086.b4-ty@b4>
Subject: Re: [PATCH v4 00/23] KVM: Fix+harden against bad uaccess using dying VM
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Nicholas Piggin <npiggin@gmail.com>, linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jim Mattson <jmattson@google.com>, 
	James Houghton <jthoughton@google.com>, Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="utf-8"
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 30 Oct 2026 14:20:48 -0700, Sean Christopherson wrote:
> Stupid SMM.  Patches 1-3 need to go to 7.4, everything else can and should wait.
> 
> Fix a class of bugs (limited to nested VMX, as far as we know) where KVM can
> corrupt an unrelated process' memory if KVM (attempts to) write to guest memory
> during VM destruction.  Because current->mm usually isn't kvm->mm when a VM is
> dying, e.g. because the associated kvm->mm process has already exited, writing
> to what KVM thinks is guest memory will corrupt the current address space if
> the associated userspace address happens to be writable in the victim.
> 
> [...]

Applied to kvm-x86 uaccess (the first three commits are already in Linus tree,
typing a comment was easier than dropping them from b4).

[01/23] KVM: Reject user accesses to guest memory if current->mm != kvm->mm
        https://github.com/kvm-x86/linux/commit/2520694e6048
[02/23] KVM: nVMX: Don't force a full nested VM-Exit when destroying a vCPU
        https://github.com/kvm-x86/linux/commit/99872af7b904
[03/23] KVM: PPC: Flush/zap all memslots on kvm_arch_flush_shadow_all()
        https://github.com/kvm-x86/linux/commit/93862ef1afdd
[04/23] KVM: x86: Drop dead check on an existing memslot not having any pages
        https://github.com/kvm-x86/linux/commit/f6e60ed623a2
[05/23] KVM: WARN and error out if memslot update encounters existing slot with no pages
        https://github.com/kvm-x86/linux/commit/5c1403b61eac
[06/23] KVM: x86: Unmap VMAs for KVM-internal memslots when the memslot is freed
        https://github.com/kvm-x86/linux/commit/9eeadce672f6
[07/23] KVM: x86: Delete non-SMM internal memslot if creating SMM memslot fails
        https://github.com/kvm-x86/linux/commit/478245fbbe15
[08/23] KVM: x86: Process all address spaces when deleting internal memslot
        https://github.com/kvm-x86/linux/commit/f1bef10c8192
[09/23] KVM: x86: Re-queue APICv update request if inhibiting APIC access page fails
        https://github.com/kvm-x86/linux/commit/8074840c5bb2
[10/23] KVM: x86: Map a separate VMA for each address space for internal memslots
        https://github.com/kvm-x86/linux/commit/79d5b8f636aa
[11/23] KVM: Disallow setting memslots when the VM is being destroyed
        https://github.com/kvm-x86/linux/commit/83e8d26455db
[12/23] KVM: Destroy memslots immediately after mmu_notifiers are unregistered
        https://github.com/kvm-x86/linux/commit/70659bd090ec
[13/23] KVM: WARN if KVM attempts to do guest-related uaccess with "wrong" process
        https://github.com/kvm-x86/linux/commit/cb34a4065053
[14/23] KVM: WARN and reject guest-based uaccess if VM is dying
        https://github.com/kvm-x86/linux/commit/c1e21d31667c
[15/23] KVM: Pre-check uaccesses in KVM's APIs to read/write guest memory
        https://github.com/kvm-x86/linux/commit/9f585edcc052
[16/23] KVM: VMX: Explicility free vmcs01, not the current VMCS, in vCPU free paths
        https://github.com/kvm-x86/linux/commit/59853c162463
[17/23] KVM: nVMX: Don't explicitly VMCLEAR+free() vmcs01's shadow VMCS when freeing vCPU
        https://github.com/kvm-x86/linux/commit/f936614805cb
[18/23] KVM: nVMX: Cancel the nested VMX Preemption Timer's hrtimer in free_nested()
        https://github.com/kvm-x86/linux/commit/5059b273b1f6
[19/23] KVM: Add lockdep-only APIs to query and assert that a vCPU is unreachable
        https://github.com/kvm-x86/linux/commit/ff641b735732
[20/23] KVM: VMX: Explicitly remove dying vCPUs from the PI wakeup list
        https://github.com/kvm-x86/linux/commit/b043ddba9d76
[21/23] KVM: nVMX: Don't switch to vmcs01 when freeing a vCPU
        https://github.com/kvm-x86/linux/commit/d1ad844b2ef5
[22/23] KVM: nVMX: Don't load+put the vCPU when freeing nested state for a dying vCPU
        https://github.com/kvm-x86/linux/commit/197d0019b2da
[23/23] KVM: x86: Rename __x86_set_memory_region() => x86_set_internal_memslot()
        https://github.com/kvm-x86/linux/commit/26efe7b31b60

--
https://github.com/kvm-x86/linux/tree/next

