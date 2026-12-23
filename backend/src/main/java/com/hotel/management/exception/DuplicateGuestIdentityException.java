package com.hotel.management.exception;

public class DuplicateGuestIdentityException extends RuntimeException {

  public DuplicateGuestIdentityException(){

      super("A guest with this identity number already exists.");
  }

}